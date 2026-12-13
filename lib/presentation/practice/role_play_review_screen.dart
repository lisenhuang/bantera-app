import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../../core/daily_goal_celebration.dart';
import '../../infrastructure/practice_audio_route.dart';
import '../../infrastructure/role_play_history.dart';
import '../../l10n/app_localizations.dart';
import 'role_play_translation.dart';

String recordingTime(int ms) {
  final seconds = ms ~/ 1000;
  return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
}

/// Playback only. No recognizer or activity tracker is attached to this route.
class RolePlayReviewScreen extends StatefulWidget {
  const RolePlayReviewScreen({
    super.key,
    required this.recording,
    this.player,
    this.locale = '',
    this.owner,
    this.initialTranslation,
    this.onTranslationChanged,
  });
  final String locale;
  final String? owner;
  final RolePlayTranslation? initialTranslation;
  final ValueChanged<RolePlayTranslation?>? onTranslationChanged;
  final RolePlayRecording recording;
  final AudioPlayer? player;
  @override
  State<RolePlayReviewScreen> createState() => _RolePlayReviewScreenState();
}

class _RolePlayReviewScreenState extends State<RolePlayReviewScreen> {
  RolePlayTranslation? _translation;
  late final _player = widget.player ?? AudioPlayer();
  late final _rows = [for (final _ in widget.recording.cues) GlobalKey()];
  late final AppLifecycleListener _lifecycle;
  late final VoidCallback _releaseGoal;
  late final StreamSubscription<Duration> _positions;
  late final StreamSubscription<void> _completion;
  late final StreamSubscription<PlayerState> _states;
  bool _playing = false,
      _ready = false,
      _failed = false,
      _finished = false,
      _foreground = true;
  int _index = 0, _ms = 0;
  int get _length => widget.recording.cues.last.endTimeMs;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialTranslation;
    if (initial != null) {
      _translation = RolePlayTranslation(
        source: widget.locale,
        language: initial.language,
        cache: initial.cache,
        initial: initial,
      )..focus(widget.recording.cues, 0);
    }
    _releaseGoal = rolePlayInteractions.begin();
    _lifecycle = AppLifecycleListener(
      onPause: () {
        _foreground = false;
        unawaited(_player.pause());
      },
      onResume: () => _foreground = true,
    );
    _states = _player.onPlayerStateChanged.listen((state) {
      if (mounted) setState(() => _playing = state == PlayerState.playing);
    }, onError: _error);
    _positions = _player.onPositionChanged.listen((p) {
      if (mounted && !_finished) _move(p.inMilliseconds);
    }, onError: _error);
    _completion = _player.onPlayerComplete.listen((_) {
      if (!mounted) return;
      setState(() {
        _finished = true;
        _playing = false;
        _ms = _length;
      });
    }, onError: _error);
    unawaited(_play(0));
  }

  void _move(int ms) {
    final next = widget.recording.cues.indexWhere((c) => c.endTimeMs > ms);
    if (next == _index && ms != 0 && (ms - _ms).abs() < 150) return;
    final follow = next >= 0 && (next != _index || ms == 0);
    setState(() {
      _ms = ms.clamp(0, _length);
      if (next >= 0) _index = next;
    });
    if (follow) {
      _translation?.focus(widget.recording.cues, next);
      _followRow(next);
    }
  }

  void _followRow(int next) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || next != _index) return;
      final row = _rows[next].currentContext;
      if (row != null) {
        Scrollable.ensureVisible(
          row,
          alignment: .28,
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 230),
        );
      }
    });
  }

  void _error(Object error) {
    if (mounted) {
      setState(() {
        _failed = true;
        _ready = false;
        _playing = false;
      });
    }
  }

  Future<void> _play([int? start]) async {
    try {
      if (start == null && _playing) {
        await _player.pause();
        return;
      }
      await PracticeAudioRoute.prepare();
      if (!mounted) return;
      if (!_ready) {
        await _player.setReleaseMode(ReleaseMode.stop);
        if (!mounted) return;
        await _player.setSourceDeviceFile(widget.recording.path);
        if (!mounted) return;
        setState(() {
          _ready = true;
          _failed = false;
        });
      }
      if (start != null || _finished) {
        final ms = start ?? 0;
        _finished = false;
        await _player.seek(Duration(milliseconds: ms));
        if (!mounted) return;
        _move(ms);
      }
      if (mounted && _foreground) await _player.resume();
    } catch (e) {
      _error(e);
    }
  }

  @override
  void dispose() {
    _translation?.dispose();
    _releaseGoal();
    _lifecycle.dispose();
    _positions.cancel();
    _completion.cancel();
    _states.cancel();
    unawaited(_player.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final recording = widget.recording;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.rolePlayReview),
        actions: [
          RolePlayTranslationAction(
            source: widget.locale,
            owner: widget.owner,
            value: _translation,
            enabled: _ready,
            pause: () async {
              if (_playing) await _play();
            },
            onChanged: (value) {
              _translation?.dispose();
              setState(() => _translation = value);
              widget.onTranslationChanged?.call(value);
              value?.focus(recording.cues, _index);
              _followRow(_index);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        for (final (i, cue) in recording.cues.indexed)
                          Card(
                            key: _rows[i],
                            margin: const EdgeInsets.only(bottom: 10),
                            clipBehavior: Clip.antiAlias,
                            color: i == _index
                                ? colors.primary.withValues(alpha: .11)
                                : colors.surfaceContainerLow,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                              side: BorderSide(
                                color: i == _index
                                    ? colors.primary
                                    : colors.outlineVariant.withValues(
                                        alpha: .35,
                                      ),
                                width: 1.5,
                              ),
                            ),
                            child: ListTile(
                              selected: i == _index,
                              contentPadding: const EdgeInsets.all(16),
                              onTap: !_ready || recording.skipped.contains(i)
                                  ? null
                                  : () => _play(cue.startTimeMs),
                              title: Row(
                                children: [
                                  Icon(
                                    i == _index && _playing
                                        ? Icons.graphic_eq_rounded
                                        : i % 2 == recording.role
                                        ? Icons.person_outline_rounded
                                        : Icons.volume_up_outlined,
                                    size: 19,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      '${i + 1} · ${i % 2 == recording.role ? l.aiDialogueYou : "Bantera"}',
                                      style: theme.textTheme.labelLarge,
                                    ),
                                  ),
                                  Text(
                                    recording.skipped.contains(i)
                                        ? l.rolePlaySkipped
                                        : recordingTime(cue.startTimeMs),
                                    style: theme.textTheme.labelMedium,
                                  ),
                                ],
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cue.originalText,
                                      style: theme.textTheme.bodyLarge
                                          ?.copyWith(
                                            fontSize: 18,
                                            height: 1.45,
                                          ),
                                    ),
                                    if (_translation != null)
                                      _translation!.subtitle(context, cue),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
                  child: Column(
                    children: [
                      LinearProgressIndicator(
                        value: _length == 0 ? 0 : _ms / _length,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const SizedBox(height: 10),
                      if (_failed) Text(l.rolePlayPlaybackError),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l.rolePlayProgress(
                                _index + 1,
                                recording.cues.length,
                              ),
                            ),
                          ),
                          if (!_ready && !_failed)
                            const CircularProgressIndicator()
                          else
                            IconButton.filled(
                              iconSize: 32,
                              tooltip: _failed
                                  ? l.rolePlayTryAgain
                                  : _finished
                                  ? l.rolePlayReplay
                                  : _playing
                                  ? l.rolePlayPause
                                  : l.continueLabel,
                              onPressed: () => _play(),
                              icon: Icon(
                                _failed || _finished
                                    ? Icons.replay_rounded
                                    : _playing
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                              ),
                            ),
                          Expanded(
                            child: Text(
                              '${recordingTime(_ms)} / ${recordingTime(_length)}',
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
