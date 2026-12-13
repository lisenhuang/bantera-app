import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../core/daily_goal_celebration.dart';
import '../../core/word_activity_notifier.dart';
import '../../domain/activity/listening_word_tracker.dart';
import '../../domain/models/models.dart';
import '../../domain/practice/practice_role_play.dart';
import '../../domain/practice/role_play_words.dart';
import '../../infrastructure/role_play_history.dart';
import '../../l10n/app_localizations.dart';
import 'role_play_review_screen.dart';
import 'role_play_translation.dart';

typedef RolePlayListen =
    Future<void> Function({
      required String locale,
      String? recordingPath,
      required void Function(String transcript, bool isFinal) onResult,
      required void Function(String? error) onEnd,
      required void Function(bool active) onCapture,
    });

typedef RolePlayLinePlayback =
    Future<void> Function(Cue cue, {int? nextCueStartMs});

class PracticeRolePlayScreen extends StatefulWidget {
  const PracticeRolePlayScreen({
    super.key,
    required this.dialogue,
    required this.activity,
    required this.locale,
    required this.listen,
    required this.cancelListening,
    required this.playCue,
    required this.stopPlayback,
    this.positions,
    this.detectTurns,
    this.history,
  });

  final RolePlayDialogue dialogue;
  final RolePlayHistory? history;
  final WordActivityNotifier activity;
  final String locale;
  final Stream<Duration>? positions;
  final Future<Set<int>?> Function(List<Cue>)? detectTurns;
  final RolePlayListen listen;
  final Future<void> Function() cancelListening;
  final RolePlayLinePlayback playCue;
  final Future<void> Function() stopPlayback;

  @override
  State<PracticeRolePlayScreen> createState() => _PracticeRolePlayScreenState();
}

enum _Phase {
  chooseRole,
  openingMicrophone,
  listening,
  processingSpeech,
  closingMicrophone,
  skipping,
  playing,
  paused,
  retrySpeech,
  retryPlayback,
  complete,
}

class _PracticeRolePlayScreenState extends State<PracticeRolePlayScreen> {
  late final AppLifecycleListener _lifecycle;
  _Phase _phase = _Phase.chooseRole;
  int _role = 0;
  int _index = 0;
  int _attempt = 0;
  late final String? _ownerId;
  int _spokenWords = 0;
  int _listenedWords = 0;
  int _heardThrough = 0;
  String _transcript = '';
  List<String> _history = [];
  List<String> _partial = [];
  int _match = 0;
  VoidCallback? _releaseGoal;
  RolePlayTranslation? _translation;
  RolePlayDraft? _draft;
  RolePlayRecording? _saved;
  List<RolePlayRecording> _recordings = [];
  bool _loadingHistory = false, _historyFailed = false;
  bool _saveRecording = true,
      _preparing = false,
      _saving = false,
      _saveFailed = false;
  bool get _canRecord =>
      widget.history != null &&
      widget.history!.owner == _ownerId &&
      _ownerId == widget.activity.accountId;
  bool _resolving = false;
  bool _reviewTurns = false;
  late final _starts = widget.dialogue.cues.map((c) => c.startTimeMs).toSet();
  late RolePlayDialogue _dialogue = widget.dialogue;
  final _skipped = <int>{};
  final _matches = <int, Set<int>>{};
  final _scripts = <int, RolePlayWords>{};
  final _activeKey = GlobalKey();
  final _textKey = GlobalKey();
  final _scroll = ScrollController();
  Timer? _settle;
  StreamSubscription<Duration>? _positionSub;
  TimedRange? _spoken;
  List<TimedRange> _timed = const [];
  bool _recognitionFailed = false;
  bool _leaving = false;
  Future<void> _cleanup = Future.value();

  List<Cue> get _cues => _dialogue.cues;
  bool get _yourTurn => _dialogue.roleForCue(_index) == _role;
  RolePlayWords get _script => _scripts.putIfAbsent(
    _index,
    () => RolePlayWords(_cues[_index].originalText, widget.locale),
  );
  bool get _active => _phase != _Phase.chooseRole && _phase != _Phase.complete;

  @override
  void initState() {
    super.initState();
    _ownerId = widget.activity.accountId;
    _lifecycle = AppLifecycleListener(onPause: _interruptTurn);
    _positionSub = widget.positions?.listen(_position, onError: (Object _) {});
    if (_canRecord) {
      _loadingHistory = true;
      unawaited(_loadHistory());
    }
    if (widget.dialogue.adjustable && widget.detectTurns != null) {
      _resolving = true;
      unawaited(_resolveTurns());
    }
  }

  Future<void> _loadHistory() async {
    try {
      final entries = await widget.history!.list();
      if (mounted && _canRecord) {
        final latest = _saved;
        setState(
          () => _recordings = [
            if (latest != null &&
                !entries.any(
                  (entry) => entry.folder.path == latest.folder.path,
                ))
              latest,
            ...entries,
          ],
        );
      }
    } catch (_) {
      _historyFailed = true;
    } finally {
      if (mounted) setState(() => _loadingHistory = false);
    }
  }

  Future<void> _startPractice() async {
    if (_preparing || _saving || _active) return;
    _releaseGoal ??= rolePlayInteractions.begin();
    _saved = null;
    _saveFailed = false;
    if (_canRecord && _saveRecording) {
      setState(() => _preparing = true);
      try {
        final draft = await widget.history!.begin();
        if (!mounted || _leaving || !_canRecord) {
          await draft.discard();
          _finishGoalDeferral();
          return;
        }
        _draft = draft;
      } catch (_) {
        _saveFailed = true;
        _finishGoalDeferral();
        return;
      } finally {
        if (mounted) setState(() => _preparing = false);
      }
    }
    if (!mounted || _leaving) return;
    _scripts.clear();
    _matches.clear();
    _skipped.clear();
    _spokenWords = 0;
    _listenedWords = 0;
    await _beginTurn(0);
  }

  void _finishGoalDeferral() {
    _releaseGoal?.call();
    _releaseGoal = null;
  }

  Future<void> _saveDialogue() async {
    final draft = _draft;
    _draft = null;
    if (draft == null) return;
    if (!_canRecord ||
        !_cues.indexed.any(
          (pair) => pair.$1 % 2 == _role && !_skipped.contains(pair.$1),
        )) {
      await draft.discard();
      return;
    }
    setState(() {
      _saveFailed = false;
      _saving = true;
    });
    try {
      final result = await draft.save(_cues, _role, {..._skipped});
      if (mounted && _canRecord) {
        _saved = result;
        _recordings = [result, ..._recordings];
      }
    } catch (_) {
      if (mounted && !_leaving && _canRecord) {
        _draft = draft;
        _saveFailed = true;
      } else {
        await draft.discard();
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _review(RolePlayRecording item) async {
    if (!_canRecord) return;
    _translation?.suspend();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RolePlayReviewScreen(
          recording: item,
          locale: widget.locale,
          owner: _ownerId,
          initialTranslation: _translation,
          onTranslationChanged: (value) {
            if (!mounted) return;
            _translation?.dispose();
            setState(() => _translation = value == null ? null : RolePlayTranslation(
              source: widget.locale, language: value.language,
              cache: value.cache, initial: value,
            ));
          },
        ),
      ),
    );
    if (mounted) _translation?.focus(_cues, 0);
  }

  Future<void> _delete(RolePlayRecording item) async {
    final l = AppLocalizations.of(context)!;
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.rolePlayDeleteRecording),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.deleteLabel),
          ),
        ],
      ),
    );
    if (yes != true || !mounted || !_canRecord) return;
    try {
      await item.delete();
      if (mounted) setState(() => _recordings.remove(item));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l.practiceRecordingProcessError)),
        );
      }
    }
  }

  List<Widget> _historyRows(AppLocalizations l) {
    final local = MaterialLocalizations.of(context);
    return [
      const SizedBox(height: 24),
      Text(l.rolePlayHistory, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 8),
      if (_loadingHistory)
        const LinearProgressIndicator()
      else if (_historyFailed)
        TextButton(
          onPressed: () {
            setState(() {
              _loadingHistory = true;
              _historyFailed = false;
            });
            unawaited(_loadHistory());
          },
          child: Text(l.rolePlayTryAgain),
        )
      else if (_recordings.isEmpty)
        Text(
          l.rolePlayEmptyHistory,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      for (final entry in _recordings)
        Card(
          child: ListTile(
            leading: const Icon(Icons.play_circle_fill_rounded, size: 34),
            title: Text(
              '${local.formatMediumDate(entry.created)} · ${local.formatTimeOfDay(TimeOfDay.fromDateTime(entry.created))}',
            ),
            subtitle: Text(
              '${entry.role == 0 ? l.rolePlayFirstRole : l.rolePlaySecondRole} · ${recordingTime(entry.cues.last.endTimeMs)}',
            ),
            onTap: () => _review(entry),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              tooltip: l.deleteLabel,
              onPressed: () => _delete(entry),
            ),
          ),
        ),
    ];
  }

  // Resolve once, before showing either role. A late decoder result must
  // never change a manual correction or switch roles during practice.
  Future<void> _resolveTurns() async {
    final source = widget.dialogue;
    Set<int>? detected;
    try {
      detected = await widget.detectTurns!(source.cues).timeout(
        const Duration(seconds: 10),
      );
    } catch (_) {
      // Unsupported recordings still have editable subtitle boundaries.
    }
    if (!mounted) return;
    final starts = detected;
    setState(() {
      if (starts != null &&
          starts.length >= 2 &&
          starts.contains(source.cues.first.startTimeMs) &&
          _starts.containsAll(starts)) {
        _starts
          ..clear()
          ..addAll(starts);
        _dialogue = source.group(_starts);
      } else {
        _reviewTurns = true;
      }
      _resolving = false;
    });
  }

  void _record({int spoken = 0, int listened = 0}) {
    if (spoken + listened == 0) return;
    _spokenWords += spoken;
    _listenedWords += listened;
    if (_ownerId == null) return;
    unawaited(
      widget.activity.record(
        spoken: spoken,
        listened: listened,
        language: widget.locale,
        ownerId: _ownerId,
      ),
    );
  }

  // Recognition updates replace the previous hypothesis. Commit the latest
  // transcript just once per microphone session, never the expected script.
  void _commitSpeech() {
    _record(spoken: activityWordCount(_transcript));
    _transcript = '';
  }

  void _commitListening({bool completed = false}) {
    final line = _cues[_index].originalText;
    _record(
      listened: activityWordCount(
        completed ? line : line.substring(0, _heardThrough),
      ),
    );
    _heardThrough = 0;
  }

  void _syncActivity() {
    if (_ownerId != null && _ownerId == widget.activity.accountId) {
      unawaited(widget.activity.syncForLeaderboard());
    }
  }

  void _position(Duration position) {
    if (!mounted || _leaving || _phase != _Phase.playing) return;
    final ms = position.inMilliseconds;
    final cue = _cues[_index];
    if (ms < cue.startTimeMs || ms > cue.endTimeMs) return;
    for (final word in _timed) {
      if (word.endMs <= ms && word.end > _heardThrough) {
        _heardThrough = word.end;
      }
    }
    final range = _timed
        .where((r) => r.startMs <= ms && ms < r.endMs)
        .firstOrNull;
    if (_spoken == range) return;
    setState(() => _spoken = range);
    if (range != null) _followWord(range.start);
  }

  void _followTurn() {
    final index = _index;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || index != _index || !_active || !_scroll.hasClients) {
        return;
      }
      final row = _activeKey.currentContext;
      if (row == null) return;
      final tall = (row.size?.height ?? 0) > _scroll.position.viewportDimension;
      Scrollable.ensureVisible(
        row,
        alignment: tall ? 0 : .45,
        curve: Curves.easeOut,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 260),
      );
    });
  }

  void _followWord(int start) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_active || !_scroll.hasClients) return;
      final paragraph = _textKey.currentContext?.findRenderObject();
      if (paragraph is! RenderParagraph || !paragraph.hasSize) return;
      final height = _scroll.position.viewportDimension;
      if (paragraph.size.height < height - 64) return;
      final caret = paragraph.getOffsetForCaret(
        TextPosition(offset: start),
        Rect.zero,
      );
      final viewport = RenderAbstractViewport.of(paragraph);
      final top = viewport.getOffsetToReveal(paragraph, 0).offset + caret.dy;
      final relative = top - _scroll.offset;
      if (relative >= 0 && relative < height - 48) return;
      final target = (top - height * .35).clamp(
        0.0,
        _scroll.position.maxScrollExtent,
      );
      if (MediaQuery.disableAnimationsOf(context)) {
        _scroll.jumpTo(target);
      } else {
        _scroll.animateTo(
          target,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _positionSub?.cancel();
    _interruptTurn(leaving: true);
    _finishGoalDeferral();
    final draft = _draft;
    if (draft != null) unawaited(_cleanup.whenComplete(draft.discard));
    _translation?.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _interruptTurn({bool leaving = false}) {
    if (_leaving) return;
    _leaving = leaving;
    _settle?.cancel();
    if (_phase == _Phase.playing) _commitListening();
    _commitSpeech();
    if (leaving && _phase != _Phase.complete) _syncActivity();
    if (!_active ||
        _phase == _Phase.paused ||
        _phase == _Phase.retryPlayback ||
        _phase == _Phase.retrySpeech) {
      return;
    }
    _attempt++;
    _cleanup = Future.wait<void>([
      _ignoreCleanupError(widget.cancelListening),
      _ignoreCleanupError(widget.stopPlayback),
    ]).then((_) {});
    if (!leaving) {
      setState(() {
        _phase = _Phase.paused;
        _spoken = null;
      });
    }
  }

  Future<void> _skip(int index) async {
    if (_leaving ||
        !_active ||
        _index != index ||
        _phase == _Phase.skipping ||
        _phase == _Phase.closingMicrophone) {
      return;
    }
    final paused = _phase == _Phase.paused;
    if (_phase == _Phase.playing) _commitListening();
    _transcript = '';
    final attempt = ++_attempt;
    _settle?.cancel();
    setState(() {
      _phase = _Phase.skipping;
      _spoken = null;
    });
    // Invalidate speech and playback completions before awaiting either
    // release, including a final result arriving during the tap.
    try {
      await _cleanup;
      if (!_isCurrent(attempt)) return;
      if (_yourTurn) {
        await widget.cancelListening();
      } else {
        await widget.stopPlayback();
      }
    } catch (_) {
      if (_isCurrent(attempt)) {
        setState(() {
          _recognitionFailed = _yourTurn;
          _phase = _yourTurn ? _Phase.retrySpeech : _Phase.retryPlayback;
        });
      }
      return;
    }
    if (!_isCurrent(attempt)) return;
    _skipped.add(index);
    await _beginTurn(index + 1, paused: paused);
  }

  void _keepReadingPosition() {
    if (_partial.isEmpty) return;
    _history = [..._history, ..._partial];
    if (_history.length > _script.historyLimit) {
      _history = _history.sublist(_history.length - _script.historyLimit);
    }
    _partial = [];
  }

  void _resume() {
    if (_yourTurn && _match > 0) {
      _keepReadingPosition();
      unawaited(_beginTurn(_index, continuing: true));
    } else {
      unawaited(_beginTurn(_index));
    }
  }

  Future<void> _ignoreCleanupError(Future<void> Function() cleanup) async {
    try {
      await cleanup();
    } catch (_) {
      // The next attempt must acquire its own microphone or playback session.
    }
  }

  bool _isCurrent(int attempt) => mounted && !_leaving && attempt == _attempt;

  Future<void> _beginTurn(
    int index, {
    bool continuing = false,
    bool paused = false,
  }) async {
    _settle?.cancel();
    final attempt = ++_attempt;
    if (index == _cues.length) {
      setState(() => _phase = _Phase.complete);
      _syncActivity();
      try {
        await _saveDialogue();
      } finally {
        _finishGoalDeferral();
      }
      return;
    }
    setState(() {
      _index = index;
      _spoken = null;
      _timed = const [];
      if (!continuing) {
        _history = [];
        _partial = [];
        _matches.remove(index);
        _match = 0;
      }
      _recognitionFailed = false;
      _phase = paused
          ? _Phase.paused
          : _yourTurn
          ? _Phase.openingMicrophone
          : _Phase.playing;
    });
    _translation?.focus(_cues, index);
    if (!continuing) _followTurn();
    if (paused) return;
    await _cleanup;
    if (!_isCurrent(attempt)) return;
    final cue = _cues[index];
    if (!_yourTurn) {
      _timed = _script.timed(cue, _dialogue.timings);
      try {
        await widget.playCue(
          cue,
          nextCueStartMs: index + 1 < _cues.length
              ? _cues[index + 1].startTimeMs
              : null,
        );
      } catch (_) {
        if (_isCurrent(attempt)) {
          _commitListening();
          setState(() => _phase = _Phase.retryPlayback);
        }
        return;
      }
      if (_isCurrent(attempt)) {
        _commitListening(completed: true);
        unawaited(_beginTurn(index + 1));
      }
      return;
    }

    RolePlayReading? reading;
    void finish({bool failed = false, bool finalResult = false}) {
      if (!_isCurrent(attempt)) return;
      unawaited(
        _finishSpeech(
          attempt,
          failed: failed,
          complete:
              _partial.isNotEmpty &&
              (reading?.canAdvance(finalResult: finalResult) ?? false),
        ),
      );
    }

    try {
      await widget.listen(
        recordingPath: _draft?.nextTake(index, continuing: continuing),
        locale: widget.locale,
        onCapture: (active) {
          if (!_isCurrent(attempt)) return;
          if (!active) _settle?.cancel();
          setState(
            () => _phase = active ? _Phase.listening : _Phase.processingSpeech,
          );
        },
        onResult: (transcript, isFinal) {
          if (!_isCurrent(attempt)) return;
          final tokens = _script.heard(transcript);
          // A duplicate partial (including punctuation-only changes) must
          // not keep postponing a handoff that is already settling.
          if (!isFinal &&
              _settle?.isActive == true &&
              listEquals(tokens, _partial)) {
            return;
          }
          _settle?.cancel();
          // Each partial replaces its predecessor. Only completed microphone
          // sessions contribute to history when a speaker pauses mid-turn.
          _transcript = transcript;
          _partial = tokens;
          final result = _script.read([..._history, ..._partial]);
          reading = result;
          final found = result.matches;
          setState(() {
            _matches[index] = found;
            _match = result.percent;
          });
          if (found.isNotEmpty) _followWord(_script.words[found.first].start);
          if (isFinal) {
            finish(finalResult: true);
          } else if (_phase == _Phase.listening &&
              result.canAdvance(finalResult: false)) {
            _settle = Timer(const Duration(milliseconds: 900), finish);
          }
        },
        onEnd: (error) => finish(failed: error != null),
      );
    } catch (_) {
      finish(failed: true);
    }
  }

  Future<void> _finishSpeech(
    int attempt, {
    required bool failed,
    required bool complete,
  }) async {
    if (!_isCurrent(attempt)) return;
    _settle?.cancel();
    final closing = ++_attempt;
    _commitSpeech();
    setState(() => _phase = _Phase.closingMicrophone);
    try {
      await widget.cancelListening();
    } catch (_) {
      failed = true;
    }
    if (!_isCurrent(closing)) return;
    if (!failed && complete) {
      unawaited(_beginTurn(_index + 1));
    } else if (!failed &&
        _partial.isNotEmpty &&
        (_match > 0 || _history.isEmpty)) {
      // A pause can finalize a phrase. A restart can even lower the score.
      // Give a misheard opening another segment, but don't loop on silence.
      _keepReadingPosition();
      _settle = Timer(const Duration(milliseconds: 250), () {
        if (_isCurrent(closing)) {
          unawaited(_beginTurn(_index, continuing: true));
        }
      });
    } else {
      setState(() {
        _recognitionFailed = failed;
        _phase = _Phase.retrySpeech;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_resolving) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.rolePlayTitle)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _interruptTurn(leaving: true);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.rolePlayTitle),
          actions: [
            if (_phase != _Phase.complete)
              RolePlayTranslationAction(
                source: widget.locale,
                owner: _ownerId,
                value: _translation,
                enabled:
                    !_preparing &&
                    _phase != _Phase.closingMicrophone &&
                    _phase != _Phase.skipping,
                pause: () {
                  if (_active) _interruptTurn();
                  return _cleanup;
                },
                onChanged: (value) {
                  _translation?.dispose();
                  setState(() => _translation = value);
                  value?.focus(_cues, _active ? _index : 0);
                  if (_active) _followTurn();
                },
              ),
          ],
        ),
        body: SafeArea(
          child: Align(
            alignment: _phase == _Phase.complete
                ? Alignment.center
                : Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: _active
                  ? _conversation(l10n)
                  : ListView(
                      key: ValueKey((
                        _phase == _Phase.chooseRole,
                        _phase == _Phase.complete,
                        _index,
                      )),
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      children: switch (_phase) {
                        _Phase.chooseRole => _rolePicker(l10n),
                        _Phase.complete => _completion(l10n),
                        _ => const <Widget>[],
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _rolePicker(AppLocalizations l10n) => [
    Text(
      l10n.rolePlayChooseRole,
      style: Theme.of(context).textTheme.headlineSmall,
    ),
    const SizedBox(height: 8),
    Text(l10n.rolePlayChooseRoleDescription),
    const SizedBox(height: 16),
    RadioGroup<int>(
      groupValue: _role,
      onChanged: (value) {
        if (value != null) setState(() => _role = value);
      },
      child: Column(
        children: [
          for (var role = 0; role < 2; role++) ...[
            if (role > 0) const SizedBox(height: 12),
            Material(
              color: _role == role
                  ? Theme.of(context).colorScheme.primary.withValues(alpha: .10)
                  : Theme.of(context).colorScheme.surfaceContainerLow,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(
                  color: _role == role
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(
                          context,
                        ).colorScheme.outlineVariant.withValues(alpha: .4),
                ),
              ),
              child: RadioListTile<int>(
                value: role,
                contentPadding: const EdgeInsets.fromLTRB(4, 8, 16, 8),
                title: Text(
                  role == 0 ? l10n.rolePlayFirstRole : l10n.rolePlaySecondRole,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _cues[role].originalText.replaceAll('\n', ' '),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          height: 1.4,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (_translation != null)
                        _translation!.subtitle(context, _cues[role]),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    ),
    if (widget.dialogue.adjustable) ...[
      const SizedBox(height: 8),
      _adjustTurns(l10n),
    ],
    if (_canRecord)
      SwitchListTile.adaptive(
        contentPadding: EdgeInsets.zero,
        secondary: const Icon(Icons.save_outlined),
        title: Text(l10n.rolePlaySave),
        value: _saveRecording,
        onChanged: _preparing
            ? null
            : (value) => setState(() => _saveRecording = value),
      ),
    if (_saveFailed && _saveRecording)
      Text(
        l10n.rolePlaySaveError,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
    const SizedBox(height: 16),
    FilledButton(
      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
      onPressed: _preparing || _saving ? null : _startPractice,
      child: Text(l10n.rolePlayStart),
    ),
    if (_canRecord) ..._historyRows(l10n),
  ];

  List<Widget> _completion(AppLocalizations l10n) => [
    if (_spokenWords + _listenedWords > 0) ...[
      TweenAnimationBuilder<double>(
        tween: Tween(begin: .65, end: 1),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 480),
        curve: Curves.easeOutBack,
        builder: (_, scale, child) =>
            Transform.scale(scale: scale, child: child),
        child: Center(
          child: CircleAvatar(
            radius: 46,
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
            child: const Icon(Icons.emoji_events_rounded, size: 54),
          ),
        ),
      ),
      const SizedBox(height: 20),
      Semantics(
        header: true,
        liveRegion: true,
        child: Text(
          l10n.rolePlayCongratulations,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      const SizedBox(height: 6),
    ],
    Text(
      l10n.rolePlayComplete,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.titleMedium,
    ),
    const SizedBox(height: 24),
    Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            _total(Icons.mic_rounded, l10n.wordActivitySpoken, _spokenWords),
            _total(
              Icons.headphones_rounded,
              l10n.wordActivityListened,
              _listenedWords,
            ),
            if (_skipped.isNotEmpty)
              _total(
                Icons.skip_next_rounded,
                l10n.rolePlaySkipped,
                _skipped.length,
              ),
          ],
        ),
      ),
    ),
    const SizedBox(height: 24),
    if (_saving) ...[
      Text(l10n.rolePlaySaving, textAlign: TextAlign.center),
      const SizedBox(height: 8),
      const LinearProgressIndicator(),
      const SizedBox(height: 12),
    ],
    if (_saveFailed) ...[
      Text(
        l10n.rolePlaySaveError,
        textAlign: TextAlign.center,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
      if (_draft != null)
        TextButton.icon(
          onPressed: _saveDialogue,
          icon: const Icon(Icons.refresh),
          label: Text(l10n.rolePlayTryAgain),
        ),
    ],
    if (_saved != null && _canRecord) ...[
      FilledButton.tonalIcon(
        onPressed: () => _review(_saved!),
        icon: const Icon(Icons.play_circle_outline_rounded),
        label: Text(l10n.rolePlayReview),
      ),
      const SizedBox(height: 8),
    ],
    FilledButton(
      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
      onPressed: _saving ? null : () => Navigator.of(context).pop(),
      child: Text(l10n.rolePlayFinish),
    ),
    TextButton(
      onPressed: _saving
          ? null
          : () {
              final draft = _draft;
              _draft = null;
              if (draft != null) unawaited(draft.discard());
              setState(() {
                _saveFailed = false;
                _phase = _Phase.chooseRole;
                _translation?.focus(_cues, 0);
              });
            },
      child: Text(l10n.rolePlayReplay),
    ),
  ];

  Widget _total(IconData icon, String label, int count) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(label),
      trailing: Text(
        '$count',
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _adjustTurns(AppLocalizations l) {
    final source = widget.dialogue.cues;
    final roles = <int>[];
    var role = 0;
    for (final cue in source) {
      if (roles.isNotEmpty && _starts.contains(cue.startTimeMs)) {
        role = 1 - role;
      }
      roles.add(role);
    }
    return ExpansionTile(
      initiallyExpanded: _reviewTurns,
      leading: const Icon(Icons.tune_rounded),
      title: Text(l.rolePlayAdjust),
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(l.rolePlayAdjustHint),
        ),
        for (final (i, cue) in source.indexed)
          CheckboxListTile(
            key: ValueKey('role-boundary-$i'),
            value: _starts.contains(cue.startTimeMs),
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(cue.originalText),
            subtitle: Text(
              roles[i] == _role ? l.rolePlayYourTurn : l.rolePlayPartnerTurn,
            ),
            onChanged:
                i == 0 ||
                    (_starts.length == 2 && _starts.contains(cue.startTimeMs))
                ? null
                : (value) => setState(() {
                    if (value == true) {
                      _starts.add(cue.startTimeMs);
                    } else {
                      _starts.remove(cue.startTimeMs);
                    }
                    _dialogue = widget.dialogue.group(_starts);
                    _translation?.focus(_cues, 0);
                  }),
          ),
      ],
    );
  }

  Widget _conversation(AppLocalizations l) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final paused = _phase == _Phase.paused;
    final listening = _phase == _Phase.listening;
    final index = _index;
    final transitioning =
        _phase == _Phase.skipping || _phase == _Phase.closingMicrophone;
    final retry =
        _phase == _Phase.retrySpeech || _phase == _Phase.retryPlayback;
    final status = switch (_phase) {
      _Phase.openingMicrophone => l.rolePlayGettingReady,
      _Phase.retrySpeech =>
        _recognitionFailed ? l.rolePlayRecognitionError : l.rolePlayRetryLine,
      _Phase.retryPlayback => l.rolePlayPlaybackError,
      _ => null,
    };
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 12, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.rolePlayProgress(_index + 1, _cues.length),
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: (_index + 1) / _cues.length,
                      backgroundColor: colors.primary.withValues(alpha: .17),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * .38,
                ),
                child: TextButton.icon(
                  key: const Key('role-play-skip'),
                  onPressed: transitioning
                      ? null
                      : () => unawaited(_skip(index)),
                  icon: const Icon(Icons.skip_next_rounded, size: 22),
                  label: Text(l.rolePlaySkip),
                ),
              ),
              IconButton.filledTonal(
                style: IconButton.styleFrom(
                  backgroundColor: colors.primary.withValues(alpha: .14),
                  foregroundColor: colors.primary,
                ),
                tooltip: paused ? l.continueLabel : l.rolePlayPause,
                onPressed: retry || transitioning
                    ? null
                    : paused
                    ? _resume
                    : _interruptTurn,
                icon: Icon(
                  paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, cue) in _cues.indexed) _turnCard(i, cue, l),
              ],
            ),
          ),
        ),
        Material(
          color: colors.surface,
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * .32,
            ),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: colors.outlineVariant)),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      if (listening)
                        const _ListeningMic()
                      else
                        Icon(
                          _yourTurn
                              ? Icons.mic_off_outlined
                              : Icons.graphic_eq_rounded,
                          color: colors.primary,
                        ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _yourTurn
                                  ? l.rolePlayYourTurn
                                  : l.rolePlayPartnerTurn,
                              style: theme.textTheme.titleMedium,
                            ),
                            if (listening)
                              Semantics(
                                liveRegion: true,
                                child: Text(
                                  l.rolePlayListening,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: _green(theme),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (_yourTurn)
                        Flexible(
                          child: Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: Text(
                              l.rolePlayMatch(_match),
                              textAlign: TextAlign.end,
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (_yourTurn) ...[
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: _match / 100,
                      color: _green(theme),
                      backgroundColor: colors.onSurface.withValues(alpha: .12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l.rolePlayMatchGoal(rolePlayPassPercent),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                  if (status != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        status,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  if (retry || paused) ...[
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: _resume,
                      child: Text(
                        paused ? l.continueLabel : l.rolePlayTryAgain,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Color _green(ThemeData theme) => theme.brightness == Brightness.dark
      ? const Color(0xff70e3ac)
      : const Color(0xff006c43);

  Widget _turnCard(int i, Cue cue, AppLocalizations l) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final mine = _dialogue.roleForCue(i) == _role;
    final active = i == _index;
    final matched = _matches[i];
    final spoken = active && !mine && _phase == _Phase.playing ? _spoken : null;
    final text = cue.originalText;
    final spans = <InlineSpan>[];
    var cursor = 0;
    void mark(int start, int end, TextStyle style) {
      if (start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, start)));
      }
      spans.add(TextSpan(text: text.substring(start, end), style: style));
      cursor = end;
    }

    if (mine && matched != null && matched.isNotEmpty) {
      final script = _scripts[i]!;
      final green = _green(theme);
      final style = TextStyle(
        color: green,
        backgroundColor: green.withValues(alpha: .10),
        decoration: TextDecoration.underline,
        decorationColor: green,
      );
      for (final (index, word) in script.words.indexed) {
        if (matched.contains(index)) mark(word.start, word.end, style);
      }
    } else if (spoken != null) {
      mark(
        spoken.start,
        spoken.end,
        const TextStyle(
          backgroundColor: Color(0xffffd462),
          color: Color(0xff2e2100),
          decoration: TextDecoration.underline,
        ),
      );
    }
    if (cursor < text.length) spans.add(TextSpan(text: text.substring(cursor)));
    return Semantics(
      selected: active,
      container: true,
      child: Container(
        key: active ? _activeKey : ValueKey('role-row-$i'),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: active
              ? colors.primary.withValues(alpha: .11)
              : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: active
                ? colors.primary
                : colors.outlineVariant.withValues(alpha: .35),
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  mine
                      ? Icons.person_outline_rounded
                      : Icons.graphic_eq_rounded,
                  size: 18,
                  color: active ? colors.primary : colors.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${i + 1} · ${mine ? l.aiDialogueYou : "Bantera"}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: active ? colors.primary : colors.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (_skipped.contains(i))
                  Icon(
                    Icons.skip_next_rounded,
                    semanticLabel: l.rolePlaySkipped,
                    color: colors.onSurfaceVariant,
                    size: 20,
                  )
                else if (i < _index)
                  Icon(
                    Icons.check_circle_outline_rounded,
                    color: _green(theme),
                    size: 18,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text.rich(
              TextSpan(children: spans),
              key: active ? _textKey : null,
              textDirection:
                  const {
                    'ar',
                    'he',
                    'fa',
                    'ur',
                  }.contains(widget.locale.split(RegExp('[-_]')).first)
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              // Keep the same text metrics across highlights and handoffs.
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 18,
                height: 1.45,
                fontWeight: FontWeight.w500,
                color: active ? colors.onSurface : colors.onSurfaceVariant,
              ),
            ),
            if (_translation != null) _translation!.subtitle(context, cue),
          ],
        ),
      ),
    );
  }
}

/// A listening indicator, not an estimate of input volume.
class _ListeningMic extends StatefulWidget {
  const _ListeningMic();

  @override
  State<_ListeningMic> createState() => _ListeningMicState();
}

class _ListeningMicState extends State<_ListeningMic>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1350),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.stop();
      _pulse.value = .4;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat();
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final color = dark ? const Color(0xff70e3ac) : const Color(0xff00794c);
    return RepaintBoundary(
      key: const Key('role-play-live-mic'),
      child: SizedBox.square(
        dimension: 48,
        child: AnimatedBuilder(
          animation: _pulse,
          child: DecoratedBox(
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Icon(
                Icons.mic_rounded,
                size: 22,
                color: dark ? const Color(0xff092b20) : Colors.white,
              ),
            ),
          ),
          builder: (context, child) {
            final t = Curves.easeOut.transform(_pulse.value);
            return Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  key: const Key('role-play-mic-pulse'),
                  width: 34 + 14 * t,
                  height: 34 + 14 * t,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withValues(alpha: .34 * (1 - t)),
                  ),
                ),
                child!,
              ],
            );
          },
        ),
      ),
    );
  }
}
