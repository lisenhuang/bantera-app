import 'dart:async';
import 'dart:io';

import 'package:app/domain/models/models.dart';
import 'package:app/core/apple_system_version.dart';
import 'package:flutter/services.dart';
import 'package:app/infrastructure/role_play_history.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:app/presentation/practice/role_play_review_screen.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Player extends Fake implements AudioPlayer {
  final positions = StreamController<Duration>.broadcast();
  final states = StreamController<PlayerState>.broadcast();
  final done = StreamController<void>.broadcast();
  final seeks = <int>[];
  String? path;
  int plays = 0;
  @override
  Stream<PlayerState> get onPlayerStateChanged => states.stream;
  @override
  Stream<Duration> get onPositionChanged => positions.stream;
  @override
  Stream<void> get onPlayerComplete => done.stream;
  @override
  Future<void> setReleaseMode(ReleaseMode releaseMode) async {}
  @override
  Future<void> setSourceDeviceFile(String path, {String? mimeType}) async {
    this.path = path;
  }

  @override
  Future<void> resume() async {
    plays++;
    states.add(PlayerState.playing);
  }

  @override
  Future<void> pause() async {
    states.add(PlayerState.paused);
  }

  @override
  Future<void> seek(Duration position) async {
    seeks.add(position.inMilliseconds);
  }

  @override
  Future<void> dispose() async {
    await positions.close();
    await states.close();
    await done.close();
  }
}

void main() {
  testWidgets(
    'review translates the saved script and pauses both voices until resumed',
    (tester) async {
      translationCapabilityForTesting = true;
      addTearDown(() => translationCapabilityForTesting = null);
      final player = _Player();
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('bantera/translation'),
        (call) async {
          if (call.method == 'getSupportedTranslationLocales') {
            return [
              {
                'identifier': 'fr',
                'displayName': 'French',
                'isInstalled': true,
              },
            ];
          }
          final input = (call.arguments as Map)['cues'] as List;
          final cue = input.single as Map;
          final id = cue['id'] as String;
          expect(cue['text'], id == '0' ? 'Hello' : 'Thanks');
          return [
            {'id': id, 'translatedText': id == '0' ? 'Bonjour' : 'Merci'},
          ];
        },
      );
      final entry = RolePlayRecording(
        Directory('/session'),
        DateTime.now(),
        0,
        [
          for (final (i, text) in ['Hello', 'Thanks'].indexed)
            Cue(
              id: '$i',
              startTimeMs: i * 1000,
              endTimeMs: (i + 1) * 1000,
              originalText: text,
              translatedText: '',
            ),
        ],
        {},
      );
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: RolePlayReviewScreen(
            recording: entry,
            player: player,
            locale: 'en-US',
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('role-translate')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('French'));
      await tester.pumpAndSettle();
      expect(find.text('Bonjour'), findsOneWidget);
      expect(find.text('Merci'), findsOneWidget);
      expect(find.text('Thanks'), findsOneWidget);
      expect(find.byIcon(Icons.mic_rounded), findsNothing);
      expect(player.plays, 1);
      await tester.tap(find.byIcon(Icons.play_arrow_rounded));
      await tester.pumpAndSettle();
      expect(player.plays, 2);
      expect(player.seeks, [0]);
    },
  );

  testWidgets(
    'autoplays both voices, follows turns, supports pause, jump and replay without a microphone',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 650);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final player = _Player();
      final entry =
          RolePlayRecording(Directory('/session'), DateTime.now(), 1, [
            for (var i = 0; i < 10; i++)
              Cue(
                id: '$i',
                startTimeMs: 1000 * i,
                endTimeMs: 1000 * (i + 1),
                originalText: 'Dialogue sentence $i',
                translatedText: '',
              ),
          ], {});
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: RolePlayReviewScreen(recording: entry, player: player),
        ),
      );
      await tester.pumpAndSettle();
      expect(player.path, '/session/review.wav');
      expect(player.plays, 1);
      expect(find.text('Line 1 of 10'), findsOneWidget);
      expect(find.byIcon(Icons.mic_rounded), findsNothing);
      player.positions.add(const Duration(milliseconds: 1300));
      await tester.pumpAndSettle();
      expect(find.text('Line 2 of 10'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.pause_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.play_arrow_rounded));
      await tester.pumpAndSettle();
      expect(player.plays, 2);
      expect(player.seeks, [0]);
      player.positions.add(const Duration(milliseconds: 9500));
      await tester.pumpAndSettle();
      expect(find.text('Line 10 of 10'), findsOneWidget);
      await tester.tap(find.text('Dialogue sentence 8'));
      await tester.pumpAndSettle();
      expect(player.seeks.last, 8000);
      player.done.add(null);
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.replay_rounded));
      await tester.pumpAndSettle();
      expect(player.seeks.last, 0);
      expect(find.text('Line 1 of 10'), findsOneWidget);
    },
  );
}
