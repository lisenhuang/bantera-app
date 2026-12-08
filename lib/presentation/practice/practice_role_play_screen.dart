import 'dart:async';

import 'package:flutter/material.dart';

import '../../domain/models/models.dart';
import '../../domain/practice/practice_role_play.dart';
import '../../l10n/app_localizations.dart';

typedef RolePlayListen =
    Future<void> Function({
      required String locale,
      required void Function(String transcript, bool isFinal) onResult,
      required void Function(String? error) onEnd,
    });

typedef RolePlayLinePlayback =
    Future<void> Function(Cue cue, {int? nextCueStartMs});

class PracticeRolePlayScreen extends StatefulWidget {
  const PracticeRolePlayScreen({
    super.key,
    required this.dialogue,
    required this.locale,
    required this.listen,
    required this.cancelListening,
    required this.playCue,
    required this.stopPlayback,
  });

  final RolePlayDialogue dialogue;
  final String locale;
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
  closingMicrophone,
  playing,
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
  String _transcript = '';
  int? _match;
  bool _recognitionFailed = false;
  bool _leaving = false;
  Future<void> _cleanup = Future.value();

  List<Cue> get _cues => widget.dialogue.cues;
  bool get _yourTurn => widget.dialogue.roleForCue(_index) == _role;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onPause: _interruptTurn);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _interruptTurn(leaving: true);
    super.dispose();
  }

  void _interruptTurn({bool leaving = false}) {
    if (_leaving) return;
    _leaving = leaving;
    switch (_phase) {
      case _Phase.chooseRole:
      case _Phase.complete:
      case _Phase.retrySpeech:
      case _Phase.retryPlayback:
        return;
      default:
        _attempt++;
        _cleanup = Future.wait<void>([
          _ignoreCleanupError(widget.cancelListening),
          _ignoreCleanupError(widget.stopPlayback),
        ]).then((_) {});
        if (!leaving) {
          setState(() {
            _phase = _yourTurn ? _Phase.retrySpeech : _Phase.retryPlayback;
            _recognitionFailed = false;
          });
        }
    }
  }

  Future<void> _ignoreCleanupError(Future<void> Function() cleanup) async {
    try {
      await cleanup();
    } catch (_) {
      // A closed route cannot recover a platform failure during cleanup.
    }
  }

  bool _isCurrent(int attempt) => mounted && attempt == _attempt;

  Future<void> _beginTurn(int index) async {
    final attempt = ++_attempt;
    if (index == _cues.length) {
      setState(() => _phase = _Phase.complete);
      return;
    }
    setState(() {
      _index = index;
      _transcript = '';
      _match = null;
      _recognitionFailed = false;
      _phase = _yourTurn ? _Phase.openingMicrophone : _Phase.playing;
    });
    await _cleanup;
    if (!_isCurrent(attempt)) return;

    final cue = _cues[index];
    if (!_yourTurn) {
      try {
        await widget.playCue(
          cue,
          nextCueStartMs: index + 1 < _cues.length
              ? _cues[index + 1].startTimeMs
              : null,
        );
      } catch (_) {
        if (_isCurrent(attempt)) setState(() => _phase = _Phase.retryPlayback);
        return;
      }
      if (_isCurrent(attempt)) unawaited(_beginTurn(index + 1));
      return;
    }

    try {
      await widget.listen(
        locale: widget.locale,
        onResult: (transcript, isFinal) {
          if (!_isCurrent(attempt)) return;
          final match = rolePlayMatchPercent(
            transcript,
            cue.originalText,
            widget.locale,
          );
          setState(() {
            _transcript = transcript;
            _match = match;
          });
          if (isFinal) {
            unawaited(
              _finishSpeech(attempt, passed: match >= rolePlayPassPercent),
            );
          }
        },
        onEnd: (error) {
          if (!_isCurrent(attempt)) return;
          unawaited(_finishSpeech(attempt, failed: error != null));
        },
      );
      if (_isCurrent(attempt)) setState(() => _phase = _Phase.listening);
    } catch (_) {
      if (_isCurrent(attempt)) {
        unawaited(_finishSpeech(attempt, failed: true));
      }
    }
  }

  Future<void> _finishSpeech(
    int attempt, {
    bool passed = false,
    bool failed = false,
  }) async {
    if (!_isCurrent(attempt)) return;
    final closing = ++_attempt;
    setState(() => _phase = _Phase.closingMicrophone);
    try {
      await widget.cancelListening();
    } catch (_) {
      failed = true;
    }
    if (!_isCurrent(closing)) return;
    if (passed && !failed) {
      unawaited(_beginTurn(_index + 1));
      return;
    }
    setState(() {
      _recognitionFailed = failed;
      _phase = _Phase.retrySpeech;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _interruptTurn(leaving: true);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.rolePlayTitle)),
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ListView(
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
                  _ => _activeTurn(l10n),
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
          RadioListTile<int>(
            value: 0,
            title: Text(l10n.rolePlayFirstRole),
            subtitle: Text(
              _cues.first.originalText,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          RadioListTile<int>(
            value: 1,
            title: Text(l10n.rolePlaySecondRole),
            subtitle: Text(
              _cues[1].originalText,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ),
    const SizedBox(height: 16),
    FilledButton(
      onPressed: () => unawaited(_beginTurn(0)),
      child: Text(l10n.rolePlayStart),
    ),
  ];

  List<Widget> _completion(AppLocalizations l10n) => [
    Text(
      l10n.rolePlayComplete,
      style: Theme.of(context).textTheme.headlineSmall,
    ),
    const SizedBox(height: 20),
    FilledButton(
      onPressed: () => Navigator.of(context).pop(),
      child: Text(l10n.rolePlayFinish),
    ),
    TextButton(
      onPressed: () => setState(() => _phase = _Phase.chooseRole),
      child: Text(l10n.rolePlayReplay),
    ),
  ];

  List<Widget> _activeTurn(AppLocalizations l10n) {
    final theme = Theme.of(context);
    final progress = l10n.rolePlayProgress(_index + 1, _cues.length);
    final status = switch (_phase) {
      _Phase.openingMicrophone => l10n.rolePlayGettingReady,
      _Phase.listening => l10n.rolePlayListening,
      _Phase.retrySpeech =>
        _recognitionFailed
            ? l10n.rolePlayRecognitionError
            : l10n.rolePlayRetryLine,
      _Phase.retryPlayback => l10n.rolePlayPlaybackError,
      _ => null,
    };
    return [
      Text(progress, style: theme.textTheme.labelLarge),
      const SizedBox(height: 8),
      LinearProgressIndicator(value: (_index + 1) / _cues.length),
      const SizedBox(height: 20),
      Text(
        _yourTurn ? l10n.rolePlayYourTurn : l10n.rolePlayPartnerTurn,
        style: theme.textTheme.titleMedium?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
      const SizedBox(height: 8),
      Text(_cues[_index].originalText, style: theme.textTheme.headlineSmall),
      const SizedBox(height: 16),
      if (_yourTurn) Text(l10n.rolePlayMatchGoal(rolePlayPassPercent)),
      if (_match case final percent?) ...[
        const SizedBox(height: 12),
        Text(l10n.rolePlayMatch(percent), style: theme.textTheme.titleMedium),
      ],
      if (_transcript.isNotEmpty) ...[
        const SizedBox(height: 8),
        Text(l10n.rolePlayHeard, style: theme.textTheme.labelLarge),
        Text(_transcript),
      ],
      if (status != null) ...[const SizedBox(height: 12), Text(status)],
      if (_phase == _Phase.retrySpeech || _phase == _Phase.retryPlayback) ...[
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => unawaited(_beginTurn(_index)),
          child: Text(l10n.rolePlayTryAgain),
        ),
      ],
    ];
  }
}
