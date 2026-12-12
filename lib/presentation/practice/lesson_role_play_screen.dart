import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../core/word_activity_notifier.dart';
import '../../domain/models/models.dart';
import '../../domain/practice/practice_role_play.dart';
import '../../infrastructure/practice_audio_cache.dart';
import '../../infrastructure/practice_playback_speed_store.dart';
import '../../infrastructure/role_play_recognizer.dart';
import '../../l10n/app_localizations.dart';
import 'practice_role_play_screen.dart';
import 'role_play_cue_playback.dart';

/// Opens directly from lesson details without starting a shadowing session or
/// changing the learner's saved cue position.
class LessonRolePlayScreen extends StatefulWidget {
  const LessonRolePlayScreen({
    super.key,
    required this.media,
    required this.dialogue,
  });
  final MediaItem media;
  final RolePlayDialogue dialogue;

  @override
  State<LessonRolePlayScreen> createState() => _LessonRolePlayScreenState();
}

class _LessonRolePlayScreenState extends State<LessonRolePlayScreen> {
  AudioPlayer? _player;
  RolePlayCuePlayback? _playback;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final media = widget.media;
    AudioPlayer? player;
    try {
      var path = media.localVideoPath?.trim() ?? '';
      if (path.isEmpty) {
        final cached = await PracticeAudioCache.instance.getAudioFile(
          mediaId: media.id,
          url: media.videoUrl!.trim(),
          headers: media.mediaHeaders,
        );
        path = cached.file.path;
      }
      final speed = await PracticePlaybackSpeedStore.instance.getSpeed();
      if (!mounted) return;
      player = AudioPlayer();
      await player.setReleaseMode(ReleaseMode.stop);
      await player.setSourceDeviceFile(path);
      if (speed != 1) await player.setPlaybackRate(speed);
      if (!mounted) {
        await player.dispose();
        return;
      }
      _player = player;
      final playback = RolePlayCuePlayback(
        audioPlayer: player,
        playbackSpeed: speed,
      );
      setState(() => _playback = playback);
      unawaited(WakelockPlus.enable());
    } catch (_) {
      await player?.dispose();
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _release() async {
    await _playback?.stop();
    await _player?.dispose();
  }

  @override
  void dispose() {
    if (_player != null) unawaited(WakelockPlus.disable());
    unawaited(_release());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final playback = _playback;
    if (playback == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l.rolePlayTitle)),
        body: Center(
          child: _failed
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l.rolePlayPlaybackError),
                    TextButton(
                      onPressed: () {
                        setState(() => _failed = false);
                        unawaited(_load());
                      },
                      child: Text(l.rolePlayTryAgain),
                    ),
                  ],
                )
              : const CircularProgressIndicator(),
        ),
      );
    }
    final recognizer = RolePlayRecognizer();
    final accent = widget.media.accent.trim();
    final language = widget.media.spokenLanguage.trim();
    return PracticeRolePlayScreen(
      activity: WordActivityNotifier.instance,
      dialogue: widget.dialogue,
      locale: accent.isNotEmpty
          ? accent
          : language.isNotEmpty
          ? language
          : 'en',
      listen: recognizer.listen,
      cancelListening: recognizer.cancel,
      history: playback.historyFor(
        WordActivityNotifier.instance.accountId,
        widget.media.id,
      ),
      detectTurns: playback.detectTurns,
      playCue: playback.play,
      stopPlayback: playback.stop,
      positions: _player!.onPositionChanged.where(
        (_) => _player!.state == PlayerState.playing,
      ),
    );
  }
}
