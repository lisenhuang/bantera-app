import 'dart:async';

import 'package:app/domain/models/models.dart';
import 'package:app/presentation/practice/role_play_cue_playback.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _Player extends Fake implements AudioPlayer {
  final positions = StreamController<Duration>.broadcast();
  final completion = StreamController<void>.broadcast();
  final seekStarted = Completer<Duration>();
  final resumeStarted = Completer<void>();
  final pauseStarted = Completer<void>();
  Future<void>? allowSeek;
  Future<void>? allowPause;

  @override
  Stream<Duration> get onPositionChanged => positions.stream;

  @override
  Stream<void> get onPlayerComplete => completion.stream;

  @override
  Future<void> seek(Duration position) async {
    seekStarted.complete(position);
    await allowSeek;
  }

  @override
  Future<void> resume() async => resumeStarted.complete();

  @override
  Future<void> pause() async {
    pauseStarted.complete();
    await allowPause;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final cue = Cue(
    id: 'cue',
    startTimeMs: 1000,
    endTimeMs: 4000,
    originalText: 'Good to see you.',
    translatedText: '',
  );
  late _Player player;
  late RolePlayCuePlayback playback;

  setUp(() {
    player = _Player();
    playback = RolePlayCuePlayback(audioPlayer: player, playbackSpeed: 1);
  });

  tearDown(() async {
    await player.positions.close();
    await player.completion.close();
  });

  test('waits for position and for pause before completing the turn', () async {
    final allowPause = Completer<void>();
    player.allowPause = allowPause.future;
    var completed = false;
    final turn = playback.play(cue, nextCueStartMs: 3000).then((_) {
      completed = true;
    });

    expect(await player.seekStarted.future, const Duration(seconds: 1));
    await player.resumeStarted.future;
    player.positions.add(const Duration(milliseconds: 2999));
    await Future<void>.delayed(Duration.zero);
    expect(player.pauseStarted.isCompleted, isFalse);

    player.positions.add(const Duration(seconds: 3));
    await player.pauseStarted.future;
    expect(completed, isFalse);
    allowPause.complete();
    await turn;
  });

  test('stop during audio route preparation suppresses the seek', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const channel = MethodChannel('bantera/media_audio');
    final prepareStarted = Completer<void>();
    final allowPrepare = Completer<void>();
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'preparePlayback');
      prepareStarted.complete();
      await allowPrepare.future;
      return null;
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    });

    final turn = playback.play(cue);
    await prepareStarted.future;
    final stopped = playback.stop();
    allowPrepare.complete();
    await stopped;
    await turn;
    expect(player.seekStarted.isCompleted, isFalse);
  });

  test('stop waits for a pending seek and prevents playback', () async {
    final allowSeek = Completer<void>();
    player.allowSeek = allowSeek.future;
    final turn = playback.play(cue);
    await player.seekStarted.future;

    var stopped = false;
    final stopping = playback.stop().then((_) => stopped = true);
    await Future<void>.delayed(Duration.zero);
    expect(stopped, isFalse);
    allowSeek.complete();
    await stopping;
    await turn;
    expect(player.resumeStarted.isCompleted, isFalse);
  });

  test('pauses when media ends without a final position update', () async {
    final turn = playback.play(cue);
    await player.resumeStarted.future;
    player.completion.add(null);
    await turn;
    expect(player.pauseStarted.isCompleted, isTrue);
  });

  testWidgets('times out a stalled cue and pauses the player', (tester) async {
    final turn = playback.play(cue);
    final failed = expectLater(turn, throwsA(isA<TimeoutException>()));
    await tester.pump();
    expect(player.resumeStarted.isCompleted, isTrue);
    await tester.pump(const Duration(seconds: 12));
    await failed;
    expect(player.pauseStarted.isCompleted, isTrue);
  });
}
