import 'dart:async';
import 'dart:io';

import 'package:app/core/apple_system_version.dart';
import 'package:app/core/settings_notifier.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/infrastructure/play_all_pause_store.dart';
import 'package:app/infrastructure/practice_playback_speed_store.dart';
import 'package:app/infrastructure/practice_sentence_mode_store.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:app/presentation/practice/practice_player_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';

class _Video extends VideoPlayerPlatform {
  Duration position = Duration.zero;
  bool playing = false;

  @override
  Future<void> init() async {}
  @override
  Future<int> createWithOptions(VideoCreationOptions options) async => 1;
  @override
  Stream<VideoEvent> videoEventsFor(int playerId) => Stream.value(
    VideoEvent(
      eventType: VideoEventType.initialized,
      size: const Size(640, 360),
      duration: const Duration(seconds: 60),
    ),
  );
  @override
  Widget buildViewWithOptions(VideoViewOptions options) => const SizedBox();
  @override
  Future<void> setLooping(int playerId, bool looping) async {}
  @override
  Future<void> setVolume(int playerId, double volume) async {}
  @override
  Future<void> setPlaybackSpeed(int playerId, double speed) async {}
  @override
  Future<void> dispose(int playerId) async {}
  @override
  Future<void> play(int playerId) async => playing = true;
  @override
  Future<void> pause(int playerId) async => playing = false;
  @override
  Future<Duration> getPosition(int playerId) async => position;
  @override
  Future<void> seekTo(int playerId, Duration position) async {
    this.position = position;
  }
}

Future<_Video> _openVideo(
  WidgetTester tester, {
  int secondStartMs = 20000,
  int lastStartMs = 22000,
  int lastEndMs = 24000,
}) async {
  final original = VideoPlayerPlatform.instance;
  final video = _Video();
  VideoPlayerPlatform.instance = video;
  addTearDown(() => VideoPlayerPlatform.instance = original);
  final messenger = tester.binding.defaultBinaryMessenger;
  final dir = Directory.systemTemp.createTempSync('bantera-video-cue-');
  addTearDown(() => dir.deleteSync(recursive: true));
  messenger.setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/path_provider'),
    (_) async => dir.path,
  );
  messenger.setMockMethodCallHandler(
    const MethodChannel('com.llfbandit.record/messages'),
    (_) async => null,
  );
  await tester.runAsync(() async {
    await PracticeSentenceModeStore.instance.load();
    await PracticePlaybackSpeedStore.instance.getSpeed();
    await PlayAllPauseStore.instance.saveSettings(
      const PlayAllSettings(
        pauseBetweenCues: PlayAllPauseBetweenCues.none,
        playsPerCue: 1,
      ),
    );
  });
  messenger.setMockMessageHandler(
    'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle',
    (_) async => const StandardMessageCodec().encodeMessage([null]),
  );
  tester.view.physicalSize = const Size(430, 1100);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final media = MediaItem(
    id: 'local-practice-timing',
    title: 'Video timing',
    description: '',
    coverUrl: '',
    creator: User(
      id: 'owner',
      displayName: 'Owner',
      avatarUrl: '',
      firstLanguage: '',
      learningLanguage: '',
      level: '',
    ),
    spokenLanguage: 'English',
    accent: 'en-AU',
    durationMs: 60000,
    localVideoPath: '/video.mp4',
    transcriptionSource: 'Local',
    cues: [
      Cue(
        id: '1',
        startTimeMs: 1000,
        endTimeMs: 3000,
        originalText: 'First.',
        translatedText: '',
      ),
      Cue(
        id: '2',
        startTimeMs: secondStartMs,
        endTimeMs: 22000,
        originalText: 'Second.',
        translatedText: '',
      ),
      Cue(
        id: '3',
        startTimeMs: lastStartMs,
        endTimeMs: lastEndMs,
        originalText: 'Last.',
        translatedText: '',
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: PracticePlayerScreen(mediaItem: media, initialCueIndex: 0),
    ),
  );
  await tester.pumpAndSettle();
  expect(video.position, const Duration(seconds: 1));
  return video;
}

Future<void> _startShadowing(WidgetTester tester, _Video video) async {
  await tester.tap(find.byIcon(CupertinoIcons.play_rectangle));
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(FilledButton, 'Start'));
  // Shadowing saves settings to disk before starting playback.
  for (var i = 0; i < 50 && !video.playing; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
  expect(video.playing, isTrue);
}

void main() {
  testWidgets('shadowing invalidates a pending reveal on automatic advance', (
    tester,
  ) async {
    translationCapabilityForTesting = true;
    addTearDown(() => translationCapabilityForTesting = null);
    final lookup = Completer<List<dynamic>>();
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('bantera/translation'),
      (_) => lookup.future,
    );
    final video = await _openVideo(tester, secondStartMs: 3000);
    final settings = SettingsNotifier.instance;
    await tester.runAsync(
      () => settings.setShowTranslationWithTranscript(true),
    );
    addTearDown(() => settings.setShowTranslationWithTranscript(false));
    await tester.pump();
    await _startShadowing(tester, video);
    await tester.tap(find.text('Show Both'));
    await tester.pump();
    expect(find.text('Translating…'), findsOneWidget);
    video.position = const Duration(milliseconds: 3050);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    expect(find.text('2/3'), findsOneWidget);
    expect(find.text('Translating…'), findsNothing);
    lookup.complete([
      {'identifier': 'fr', 'displayName': 'French', 'isInstalled': true},
    ]);
    await tester.pumpAndSettle();
    expect(find.text('Choose Translation Language'), findsNothing);
    expect(find.text('Show Both'), findsOneWidget);
    expect(video.playing, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
    'video adds 500 ms, resumes within it and replays from cue start',
    (tester) async {
      final video = await _openVideo(tester);
      expect(find.byIcon(CupertinoIcons.share), findsNothing);
      expect(find.byIcon(CupertinoIcons.bookmark), findsOneWidget);
      await tester.tap(find.byIcon(CupertinoIcons.play_circle_fill));
      await tester.pump();
      video.position = const Duration(milliseconds: 3200);
      await tester.pump(const Duration(milliseconds: 100));
      expect(video.playing, isTrue);
      await tester.tap(find.byIcon(CupertinoIcons.pause_circle_fill));
      await tester.pump();
      expect(video.playing, isFalse);
      await tester.tap(find.byIcon(CupertinoIcons.play_circle_fill));
      await tester.pump();
      expect(video.position, const Duration(milliseconds: 3200));
      expect(video.playing, isTrue);
      video.position = const Duration(milliseconds: 3499);
      await tester.pump(const Duration(milliseconds: 100));
      expect(video.playing, isTrue);
      video.position = const Duration(milliseconds: 3500);
      await tester.pump(const Duration(milliseconds: 100));
      expect(video.playing, isFalse);
      await tester.tap(find.byIcon(CupertinoIcons.play_circle_fill));
      await tester.pump();
      expect(video.position, const Duration(seconds: 1));
      expect(video.playing, isTrue);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  for (final gapMs in [-200, 0, 250, 500, 501]) {
    testWidgets('single video cue respects a $gapMs ms gap', (tester) async {
      final video = await _openVideo(tester, secondStartMs: 3000 + gapMs);
      final stopMs = gapMs <= 500 ? 3000 + gapMs : 3500;
      await tester.tap(find.byIcon(CupertinoIcons.play_circle_fill));
      await tester.pump();
      video.position = Duration(milliseconds: stopMs - 1);
      await tester.pump(const Duration(milliseconds: 100));
      expect(video.playing, isTrue);
      video.position = Duration(milliseconds: stopMs);
      await tester.pump(const Duration(milliseconds: 100));
      expect(video.playing, isFalse);
      expect(find.text('1/3'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('zero-pause shadowing plays a short gap without seeking', (
    tester,
  ) async {
    final video = await _openVideo(tester, secondStartMs: 3250);
    await _startShadowing(tester, video);
    video.position = const Duration(milliseconds: 3100);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    expect(find.text('1/3'), findsOneWidget);
    expect(video.position, const Duration(milliseconds: 3100));
    expect(video.playing, isTrue);
    video.position = const Duration(milliseconds: 3250);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('2/3'), findsOneWidget);
    expect(video.playing, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the last cue stops at the video end with only 100 ms left', (
    tester,
  ) async {
    final video = await _openVideo(tester, lastEndMs: 59900);
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.byIcon(CupertinoIcons.forward_fill));
      await tester.pumpAndSettle();
    }
    expect(find.text('3/3'), findsOneWidget);
    expect(video.playing, isTrue);
    video.position = const Duration(milliseconds: 59999);
    await tester.pump(const Duration(milliseconds: 100));
    expect(video.playing, isTrue);
    video.position = const Duration(seconds: 60);
    await tester.pump(const Duration(milliseconds: 100));
    expect(video.playing, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('zero-pause shadowing skips video gaps and the trailing outro', (
    tester,
  ) async {
    final video = await _openVideo(tester);
    await _startShadowing(tester, video);
    video.position = const Duration(milliseconds: 3500);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    expect(video.position, const Duration(seconds: 20));
    expect(video.playing, isTrue);
    // A position update just past a shared boundary should not rewind video.
    video.position = const Duration(milliseconds: 22050);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    expect(find.text('3/3'), findsOneWidget);
    expect(video.position, const Duration(milliseconds: 22050));
    expect(video.playing, isTrue);
    video.position = const Duration(milliseconds: 24499);
    await tester.pump(const Duration(milliseconds: 100));
    expect(video.playing, isTrue);
    video.position = const Duration(milliseconds: 24500);
    await tester.pump(const Duration(milliseconds: 100));
    expect(video.playing, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('zero-pause shadowing never rewinds an overlapping cue', (
    tester,
  ) async {
    final video = await _openVideo(tester, lastStartMs: 21800);
    await _startShadowing(tester, video);
    video.position = const Duration(milliseconds: 3500);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    video.position = const Duration(milliseconds: 21800);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('3/3'), findsOneWidget);
    expect(video.playing, isTrue);
    video.position = const Duration(milliseconds: 22050);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    expect(find.text('3/3'), findsOneWidget);
    expect(video.position, const Duration(milliseconds: 22050));
    expect(video.playing, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
    'a delayed update across adjacent cues still stops at the outro',
    (tester) async {
      final video = await _openVideo(tester);
      await _startShadowing(tester, video);
      video.position = const Duration(milliseconds: 3500);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump();
      video.position = const Duration(milliseconds: 24500);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('3/3'), findsOneWidget);
      expect(video.playing, isFalse);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('stop during iOS audio setup cancels the next video cue', (
    tester,
  ) async {
    final video = await _openVideo(tester);
    await _startShadowing(tester, video);
    final pending = Completer<void>();
    var preparing = false;
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    try {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('bantera/media_audio'),
        (call) async {
          preparing = true;
          await pending.future;
          return null;
        },
      );
      video.position = const Duration(milliseconds: 3500);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump();
      expect(preparing, isTrue);
      await tester.tap(find.byIcon(CupertinoIcons.stop_fill));
      await tester.pump();
      pending.complete();
      await tester.pump();
      expect(video.playing, isFalse);
      await tester.pumpWidget(const SizedBox.shrink());
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('configured pauses apply before repeats and the next video cue', (
    tester,
  ) async {
    final video = await _openVideo(tester);
    await tester.runAsync(
      () => PlayAllPauseStore.instance.saveSettings(
        const PlayAllSettings(
          pauseBetweenCues: PlayAllPauseBetweenCues.oneSecond,
          playsPerCue: 2,
        ),
      ),
    );
    await _startShadowing(tester, video);
    for (final nextStart in [1, 20]) {
      video.position = const Duration(milliseconds: 3500);
      await tester.pump(const Duration(milliseconds: 100));
      expect(video.playing, isFalse);
      await tester.pump(const Duration(milliseconds: 999));
      expect(video.playing, isFalse);
      await tester.pump(const Duration(milliseconds: 1));
      expect(video.playing, isTrue);
      expect(video.position, Duration(seconds: nextStart));
    }
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
