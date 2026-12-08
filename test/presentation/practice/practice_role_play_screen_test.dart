import 'dart:async';

import 'package:app/domain/models/models.dart';
import 'package:app/domain/practice/practice_role_play.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:app/l10n/app_localizations_en.dart';
import 'package:app/presentation/practice/practice_role_play_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _script = [
  'Please bring your umbrella.',
  'It might rain later.',
  'I will bring mine.',
  'See you outside soon.',
];
final _l10n = AppLocalizationsEn();

class _DialogueAudio {
  final events = <String>[];
  final sessions = <void Function(String, bool)>[];
  final playedCues = <({String id, int? nextCueStartMs})>[];
  final lineEndings = <Completer<void>>[];
  Completer<void>? pendingRelease;

  Future<void> listen({
    required String locale,
    required void Function(String transcript, bool isFinal) onResult,
    required void Function(String? error) onEnd,
  }) async {
    events.add('listen $locale');
    sessions.add(onResult);
  }

  Future<void> cancelListening() async {
    events.add('release microphone');
    await pendingRelease?.future;
  }

  Future<void> playCue(Cue cue, {int? nextCueStartMs}) {
    events.add('play ${cue.id}');
    playedCues.add((id: cue.id, nextCueStartMs: nextCueStartMs));
    final lineEnding = Completer<void>();
    lineEndings.add(lineEnding);
    return lineEnding.future;
  }

  Future<void> stopPlayback() async {
    events.add('stop playback');
  }
}

PracticeRolePlayScreen _screen(_DialogueAudio audio) {
  final media = MediaItem.fromJson({
    'videoUrl': 'https://example.com/dialogue.m4a',
    'isAudioOnly': true,
    'transcriptionSource': 'AI Generated',
    'cues': [
      for (final (index, line) in _script.indexed)
        {
          'id': '$index',
          'startTimeMs': index * 1500,
          'endTimeMs': index * 1500 + 1000,
          'originalText': line,
        },
    ],
  });
  return PracticeRolePlayScreen(
    dialogue: RolePlayDialogue.fromMedia(media)!,
    locale: 'en-NZ',
    listen: audio.listen,
    cancelListening: audio.cancelListening,
    playCue: audio.playCue,
    stopPlayback: audio.stopPlayback,
  );
}

MaterialApp _app(Widget home, {GlobalKey<NavigatorState>? navigatorKey}) {
  return MaterialApp(
    navigatorKey: navigatorKey,
    locale: const Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );
}

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'first role shows a live match and waits for a passing final result',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(_app(_screen(audio)));
      await _tap(tester, _l10n.rolePlayStart);

      expect(audio.events, ['listen en-NZ']);
      expect(find.text(_l10n.rolePlayYourTurn), findsOneWidget);
      expect(find.text(_script[0]), findsOneWidget);

      audio.sessions.single('Please bring your', false);
      await tester.pump();
      expect(find.text(_l10n.rolePlayMatch(75)), findsOneWidget);
      expect(audio.events, ['listen en-NZ']);

      audio.sessions.single('bring', true);
      await tester.pumpAndSettle();
      expect(find.text(_l10n.rolePlayMatch(25)), findsOneWidget);
      expect(
        find.text(_l10n.rolePlayProgress(1, _script.length)),
        findsOneWidget,
      );
      expect(audio.playedCues, isEmpty);
      await _tap(tester, _l10n.rolePlayTryAgain);

      // A result from the first attempt must never affect a later attempt.
      audio.sessions.first(_script[0], true);
      await tester.pump();
      expect(audio.playedCues, isEmpty);

      final release = audio.pendingRelease = Completer<void>();
      audio.sessions.last('Please bring your', true);
      await tester.pump();
      expect(audio.events.last, 'release microphone');
      expect(audio.playedCues, isEmpty);
      release.complete();
      await tester.pumpAndSettle();

      expect(audio.playedCues.single, (id: '1', nextCueStartMs: 3000));
      expect(find.text(_l10n.rolePlayPartnerTurn), findsOneWidget);
      expect(find.text(_script[1]), findsOneWidget);
      audio.lineEndings.single.complete();
      await tester.pumpAndSettle();
      expect(audio.events.last, 'listen en-NZ');
      expect(find.text(_script[2]), findsOneWidget);
    },
  );

  testWidgets('second role starts with the partner and finishes in cue order', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    await tester.pumpWidget(_app(_screen(audio)));
    await _tap(tester, _l10n.rolePlaySecondRole);
    await _tap(tester, _l10n.rolePlayStart);

    expect(audio.events, ['play 0']);
    expect(find.text(_l10n.rolePlayPartnerTurn), findsOneWidget);
    expect(find.text(_script[0]), findsOneWidget);
    audio.lineEndings.single.complete();
    await tester.pumpAndSettle();

    expect(audio.events, ['play 0', 'listen en-NZ']);
    audio.sessions.single(_script[1], true);
    await tester.pumpAndSettle();
    expect(audio.events.last, 'play 2');
    expect(audio.sessions, hasLength(1));
    audio.lineEndings.last.complete();
    await tester.pumpAndSettle();

    expect(find.text(_script[3]), findsOneWidget);
    audio.sessions.last(_script[3], true);
    await tester.pumpAndSettle();
    expect(audio.events, [
      'play 0',
      'listen en-NZ',
      'release microphone',
      'play 2',
      'listen en-NZ',
      'release microphone',
    ]);
    expect(find.text(_l10n.rolePlayComplete), findsOneWidget);
  });

  testWidgets('leaving a playing cue prevents the microphone from opening', (
    tester,
  ) async {
    final navigator = GlobalKey<NavigatorState>();
    final audio = _DialogueAudio();
    await tester.pumpWidget(
      _app(
        const Scaffold(body: Text('Practice player')),
        navigatorKey: navigator,
      ),
    );
    unawaited(
      navigator.currentState!.push<void>(
        MaterialPageRoute(builder: (_) => _screen(audio)),
      ),
    );
    await tester.pumpAndSettle();
    await _tap(tester, _l10n.rolePlaySecondRole);
    await _tap(tester, _l10n.rolePlayStart);
    expect(audio.events, ['play 0']);

    navigator.currentState!.pop();
    await tester.pump();
    audio.lineEndings.single.complete();
    await tester.pumpAndSettle();

    expect(audio.events, ['play 0', 'release microphone', 'stop playback']);
    expect(find.text('Practice player'), findsOneWidget);
  });
}
