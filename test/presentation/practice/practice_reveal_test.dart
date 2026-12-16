import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:app/core/apple_system_version.dart';
import 'package:app/core/auth_session_notifier.dart';
import 'package:app/core/settings_notifier.dart';
import 'package:app/core/user_profile_notifier.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/infrastructure/user_profile_cache_store.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:app/presentation/practice/practice_player_screen.dart';
import 'package:app/presentation/practice/practice_subtitle_panel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _translation = MethodChannel('bantera/translation');
const _locales = [
  {'identifier': 'fr', 'displayName': 'French', 'isInstalled': true},
];

Finder _subtitle(String text) => find.descendant(
  of: find.byType(PracticeSubtitlePanel),
  matching: find.text(text),
);

Future<void> _openPlayer(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(
    const MethodChannel('com.llfbandit.record/messages'),
    (_) async => null,
  );
  messenger.setMockMessageHandler(
    'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle',
    (_) async => const StandardMessageCodec().encodeMessage([null]),
  );
  final media = MediaItem.fromJson({
    'id': 'practice-reveal',
    'title': 'Greetings',
    'accent': 'en-US',
    'durationMs': 4000,
    'cues': [
      {'id': 'first', 'originalText': 'Hello', 'endTimeMs': 2000},
      {
        'id': 'last',
        'originalText': 'Goodbye',
        'startTimeMs': 2000,
        'endTimeMs': 4000,
      },
    ],
  });
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: PracticePlayerScreen(mediaItem: media, initialCueIndex: 0),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _toggleSetting(WidgetTester tester) async {
  await tester.tap(find.byIcon(CupertinoIcons.settings));
  await tester.pumpAndSettle();
  expect(find.text('Translation language'), findsOneWidget);
  await tester.tap(find.text('Show translation with transcript'));
  await tester.pumpAndSettle();
  await tester.tapAt(const Offset(20, 80));
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'existing settings default to separate taps and remember a change',
    () async {
      final dir = await Directory.systemTemp.createTemp('practice-settings-');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/settings.json');
      await file.writeAsString('{"themeMode":"dark"}');
      final settings = SettingsNotifier.forTesting(settingsFile: file);
      await settings.initialize();
      expect(settings.showTranslationWithTranscript, isFalse);
      await settings.setShowTranslationWithTranscript(true);
      final restored = SettingsNotifier.forTesting(settingsFile: file);
      await restored.initialize();
      expect(restored.showTranslationWithTranscript, isTrue);
      expect(restored.themeMode, ThemeMode.dark);
    },
  );

  late Directory dir;
  setUpAll(() {
    dir = Directory.systemTemp.createTempSync('practice-reveal-');
    addTearDown(() => dir.deleteSync(recursive: true));
  });
  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => dir.path,
        );
    translationCapabilityForTesting = true;
    addTearDown(() => translationCapabilityForTesting = null);
    unawaited(
      SettingsNotifier.instance.setShowTranslationWithTranscript(false),
    );
  });

  testWidgets('the switch changes two taps to one and back', (tester) async {
    // Use a saved language so the player can translate without a picker.
    final messenger = tester.binding.defaultBinaryMessenger;
    await tester.runAsync(() async {
      final session = AuthSession.fromJson({
        'accountLabel': 'learner',
        'accessToken': 'test',
        'expiresIn': 3600,
      });
      await File(
        '${dir.path}/auth_session.json',
      ).writeAsString(jsonEncode(session.toJson()));
      await UserProfileCacheStore.instance.write(
        session.cacheKey,
        UserProfile(id: 'learner', name: 'Learner', translationLanguage: 'fr'),
      );
      final profile = UserProfileNotifier.instance;
      final ready = Completer<void>();
      void checkProfile() {
        if (profile.translationLanguage == 'fr' && !ready.isCompleted) {
          ready.complete();
        }
      }

      profile.addListener(checkProfile);
      await AuthSessionNotifier.instance.initialize();
      await ready.future.timeout(const Duration(seconds: 5));
      profile.removeListener(checkProfile);
    });
    var requests = 0;
    messenger.setMockMethodCallHandler(_translation, (call) async {
      if (call.method == 'getSupportedTranslationLocales') {
        requests++;
        return _locales;
      }
      return [
        {'id': 'first', 'translatedText': 'Bonjour'},
        {'id': 'last', 'translatedText': 'Au revoir'},
      ];
    });
    await _openPlayer(tester);
    await tester.tap(find.text('Show Transcript'));
    await tester.pumpAndSettle();
    expect(_subtitle('Hello'), findsOneWidget);
    expect(_subtitle('Bonjour'), findsNothing);
    expect(requests, 0);
    await tester.tap(find.text('Translate'));
    await tester.pumpAndSettle();
    expect(_subtitle('Bonjour'), findsOneWidget);
    await tester.tap(find.text('Hide Text'));
    await tester.pumpAndSettle();
    await _toggleSetting(tester);
    expect(
      tester.widget<Text>(find.text('Show Both')).semanticsLabel,
      'Show translation with transcript',
    );
    await tester.tap(find.text('Show Both'));
    await tester.pumpAndSettle();
    expect(_subtitle('Hello'), findsOneWidget);
    expect(_subtitle('Bonjour'), findsOneWidget);
    await tester.tap(find.text('Hide Text'));
    await tester.pumpAndSettle();
    expect(_subtitle('Hello'), findsNothing);
    expect(_subtitle('Bonjour'), findsNothing);
    await _toggleSetting(tester);
    expect(find.text('Show Transcript'), findsOneWidget);
  });

  testWidgets('unavailable translation leaves the transcript easy to hide', (
    tester,
  ) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      _translation,
      (_) async => [],
    );
    unawaited(SettingsNotifier.instance.setShowTranslationWithTranscript(true));
    await _openPlayer(tester);
    await tester.tap(find.text('Show Both'));
    await tester.pumpAndSettle();
    expect(_subtitle('Hello'), findsOneWidget);
    await tester.tap(find.text('Hide Text'));
    await tester.pumpAndSettle();
    expect(_subtitle('Hello'), findsNothing);
  });

  testWidgets(
    'separate taps can still hide text when no language is available',
    (tester) async {
      var requests = 0;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        _translation,
        (_) async {
          requests++;
          return [];
        },
      );
      await _openPlayer(tester);
      await tester.tap(find.text('Show Transcript'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Translate'));
      await tester.pumpAndSettle();
      expect(_subtitle('Hello'), findsOneWidget);
      expect(find.text('Hide Text'), findsOneWidget);
      await tester.tap(find.text('Hide Text'));
      await tester.pumpAndSettle();
      expect(_subtitle('Hello'), findsNothing);
      expect(requests, 1);
      // The next reveal can try again after language settings change.
      await tester.tap(find.text('Show Transcript'));
      await tester.pumpAndSettle();
      expect(find.text('Translate'), findsOneWidget);
    },
  );

  testWidgets('a late language lookup cannot reveal the next cue', (
    tester,
  ) async {
    final pending = Completer<List<dynamic>>();
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      _translation,
      (_) => pending.future,
    );
    unawaited(SettingsNotifier.instance.setShowTranslationWithTranscript(true));
    await _openPlayer(tester);
    await tester.tap(find.text('Show Both'));
    await tester.pump();
    expect(_subtitle('Hello'), findsOneWidget);
    expect(find.text('Translating…'), findsOneWidget);
    await tester.tap(find.byIcon(CupertinoIcons.forward_fill));
    await tester.pump();
    pending.complete(_locales);
    await tester.pumpAndSettle();
    expect(find.text('2/2'), findsOneWidget);
    expect(_subtitle('Goodbye'), findsNothing);
    expect(find.text('Show Both'), findsOneWidget);
    expect(find.text('Choose Translation Language'), findsNothing);
  });

  testWidgets('unsupported devices ignore the preference without clearing it', (
    tester,
  ) async {
    translationCapabilityForTesting = false;
    unawaited(SettingsNotifier.instance.setShowTranslationWithTranscript(true));
    await _openPlayer(tester);
    expect(find.byIcon(CupertinoIcons.settings), findsNothing);
    await tester.tap(find.text('Show Transcript'));
    await tester.pumpAndSettle();
    expect(_subtitle('Hello'), findsOneWidget);
    expect(find.text('Hide Text'), findsOneWidget);
    expect(SettingsNotifier.instance.showTranslationWithTranscript, isTrue);
  });
}
