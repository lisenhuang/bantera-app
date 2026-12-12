import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';

import '../../domain/models/models.dart';
import '../../infrastructure/practice_audio_route.dart';
import '../../infrastructure/role_play_speaker_analysis.dart';
import '../../infrastructure/role_play_history.dart';

/// Plays a single role-play turn on the already loaded Practice Player media.
class RolePlayCuePlayback {
  RolePlayCuePlayback({
    required AudioPlayer audioPlayer,
    required double playbackSpeed,
  }) : _audioPlayer = audioPlayer,
       _playbackSpeed = playbackSpeed;

  final AudioPlayer _audioPlayer;
  final double _playbackSpeed;
  Future<void>? _playback;
  Completer<Object?>? _turnFinished;

  RolePlayHistory? historyFor(String? owner, String mediaId) {
    final source = _audioPlayer.source;
    if (!Platform.isIOS ||
        source is! DeviceFileSource ||
        owner == null ||
        owner.isEmpty ||
        mediaId.isEmpty) {
      return null;
    }
    return RolePlayHistory(owner, mediaId, source.path);
  }

  Future<Set<int>?> detectTurns(List<Cue> cues) async {
    final source = _audioPlayer.source;
    if (source is! DeviceFileSource) return null;
    return detectRolePlayTurns(source.path, cues);
  }

  Future<void> play(Cue cue, {int? nextCueStartMs}) async {
    if (_playback != null) throw StateError('A cue is already playing.');

    final turnFinished = Completer<Object?>();
    _turnFinished = turnFinished;
    final playback = _playCue(cue, nextCueStartMs, turnFinished);
    _playback = playback;
    try {
      await playback;
    } finally {
      _playback = null;
      _turnFinished = null;
    }
  }

  Future<void> stop() async {
    final turnFinished = _turnFinished;
    if (turnFinished == null) return;
    if (!turnFinished.isCompleted) turnFinished.complete();
    try {
      await _playback;
    } catch (_) {
      // The play caller receives playback and pause failures.
    }
  }

  Future<void> _playCue(
    Cue cue,
    int? nextCueStartMs,
    Completer<Object?> turnFinished,
  ) async {
    final start = Duration(milliseconds: cue.startTimeMs);
    final end = Duration(
      milliseconds: math.min(cue.endTimeMs, nextCueStartMs ?? cue.endTimeMs),
    );
    if (start.isNegative || start >= end) {
      throw StateError('The role-play cue has invalid timing.');
    }

    await PracticeAudioRoute.prepare();
    if (turnFinished.isCompleted) return;

    await _audioPlayer.seek(start);
    if (turnFinished.isCompleted) return;

    void finish([Object? error]) {
      if (!turnFinished.isCompleted) turnFinished.complete(error);
    }

    final audioPositions = _audioPlayer.onPositionChanged.listen((position) {
      if (position >= end) finish();
    }, onError: finish);
    final audioCompletion = _audioPlayer.onPlayerComplete.listen(
      (_) => finish(),
      onError: finish,
    );
    try {
      await _audioPlayer.resume();

      final expectedMs = ((end - start).inMilliseconds / _playbackSpeed).ceil();
      final result = await turnFinished.future.timeout(
        Duration(milliseconds: expectedMs + 8000),
      );
      if (result != null) throw result;
    } finally {
      try {
        await _audioPlayer.pause();
      } finally {
        await audioPositions.cancel();
        await audioCompletion.cancel();
      }
    }
  }
}
