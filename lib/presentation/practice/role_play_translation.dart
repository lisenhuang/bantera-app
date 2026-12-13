import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';

import '../../core/apple_system_version.dart';
import '../../domain/models/models.dart';
import '../../infrastructure/practice_translation_preferences.dart';
import '../../infrastructure/role_play_translation_cache.dart';
import '../../infrastructure/transcription_locale_option.dart';
import '../../infrastructure/translation_service.dart';
import '../../l10n/app_localizations.dart';
import '../quick_practice/practice_translation_controller.dart';
import '../quick_practice/practice_translation_dialogs.dart';
import '../quick_practice/practice_translation_route.dart';
import '../shared/adaptive_overlays.dart';

/// Translate one full turn at a time, even when playback stays paused.
/// A jump prioritizes the new position, then wraps to any unfinished turns.
class RolePlayTranslation extends ChangeNotifier {
  RolePlayTranslation({
    required String source,
    required this.language,
    required this.cache,
    RolePlayTranslation? initial,
  }) : source = practiceTranslationLocale(source) {
    if (initial != null &&
        initial.source == this.source &&
        initial.language.identifier == language.identifier) {
      _lines.addAll(initial._lines);
    }
  }

  final String source;
  final TranslationLocaleOption language;
  final RolePlayTranslationCache? cache;
  final _controller = PracticeTranslationController();
  final _lines = <String, String>{};
  final _failed = <String>{};
  String? _pending;
  int _generation = 0;
  final _queue = Queue<(int, String)>();

  String? translationFor(String text) => _lines[text];

  void focus(List<Cue> cues, int index) {
    _queue.clear();
    for (var offset = 0; offset < cues.length; offset++) {
      final i = (index + offset) % cues.length;
      final text = cues[i].originalText;
      if (!_lines.containsKey(text) && !_failed.contains(text)) {
        _queue.addLast((i, text));
      }
    }
    if (_pending != null && _pending == _queue.firstOrNull?.$2) return;
    if (_pending != null) _cancel();
    unawaited(_drain(++_generation));
  }

  void _cancel() {
    _generation++;
    _pending = null;
    _controller.clear();
  }

  void suspend() {
    _queue.clear();
    _cancel();
  }

  Future<void> _drain(int generation) async {
    bool current() => generation == _generation;
    while (current() && _queue.isNotEmpty) {
      final (index, text) = _queue.removeFirst();
      // Repeated lines and a request retained across focus changes share a result.
      if (_lines.containsKey(text) || _failed.contains(text)) continue;
      _pending = text;
      final target = practiceTranslationLocale(language.identifier);
      var result = await cache?.read(source, target, text);
      if (!current()) return;
      if (result == null) {
        await _controller.load(
          source: source,
          target: target,
          resolvedTarget: language,
          texts: {'$index': text},
          canStart: current,
          retry: true,
          // Permission for missing packs is obtained when picking a language.
          confirmDownload: () async => !language.isInstalled,
        );
        if (!current()) return;
        result = _controller.translations['$index'];
        if (result != null && cache != null) {
          unawaited(cache!.write(source, target, text, result));
        }
      }
      _pending = null;
      if (result == null) {
        _failed.add(text);
      } else {
        _lines[text] = result;
      }
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _generation++;
    _controller.dispose();
    super.dispose();
  }

  Widget subtitle(BuildContext context, Cue cue) => ListenableBuilder(
    listenable: this,
    builder: (context, _) {
      final text = cue.originalText;
      final result = _lines[text];
      final theme = Theme.of(context);
      if (result == null && !_failed.contains(text)) {
        return const SizedBox.shrink();
      }
      final rtl = const {
        'ar',
        'he',
        'fa',
        'ur',
      }.contains(practiceTranslationLanguageKey(language.identifier));
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          result ??
              AppLocalizations.of(
                context,
              )!.practiceTranslationUnavailableForCue,
          textDirection: result == null
              ? null
              : rtl
              ? TextDirection.rtl
              : TextDirection.ltr,
          style: theme.textTheme.bodyMedium?.copyWith(
            height: 1.45,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      );
    },
  );
}

class RolePlayTranslationAction extends StatefulWidget {
  const RolePlayTranslationAction({
    super.key,
    required this.source,
    required this.owner,
    required this.value,
    required this.onChanged,
    required this.pause,
    this.enabled = true,
    this.preferences,
  });
  final String source;
  final String? owner;
  final RolePlayTranslation? value;
  final ValueChanged<RolePlayTranslation?> onChanged;
  final Future<void> Function() pause;
  final bool enabled;
  final PracticeTranslationPreferences? preferences;

  @override
  State<RolePlayTranslationAction> createState() =>
      _RolePlayTranslationActionState();
}

class _RolePlayTranslationActionState extends State<RolePlayTranslationAction> {
  PracticeTranslationPreferences get _preferences =>
      widget.preferences ?? PracticeTranslationPreferences.instance;
  bool _choosing = false;
  int _revision = 0;
  String get _key =>
      'role-play:${practiceTranslationLanguageKey(widget.source)}';

  @override
  void initState() {
    super.initState();
    unawaited(_restore());
  }

  Future<void> _restore() async {
    final owner = widget.owner;
    final source = practiceTranslationLocale(widget.source);
    if (!supportsBuiltInTranslation ||
        source.isEmpty ||
        isMaoriLanguage(source) ||
        widget.value != null ||
        owner == null) {
      return;
    }
    final revision = _revision;
    bool current() =>
        mounted &&
        revision == _revision &&
        widget.owner == owner &&
        practiceTranslationLocale(widget.source) == source &&
        widget.value == null &&
        ModalRoute.of(context)?.isCurrent == true;
    try {
      final target = await _preferences.visibleTarget(owner, _key);
      if (target == null || !current()) return;
      final options = await PracticeTranslationRoute.options(
        source: source,
        canContinue: current,
      );
      if (!current()) return;
      final language = PracticeTranslationController.matching(options, target);
      if (language == null || !language.isInstalled) return;
      widget.onChanged(
        RolePlayTranslation(
          source: source,
          language: language,
          cache: RolePlayTranslationCache(owner),
        ),
      );
    } catch (_) {
      // Missing storage or language packs must never interrupt practice.
    }
  }

  Future<void> _remember(String target, {required bool visible}) async {
    final owner = widget.owner;
    if (owner == null) return;
    try {
      await _preferences.saveWithVisibility(
        owner,
        _key,
        target,
        visible: visible,
      );
    } catch (_) {
      if (!mounted || !_current) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(
              context,
            )!.practiceCouldNotSaveTranslationLanguage,
          ),
        ),
      );
    }
  }

  void _hide() {
    _revision++;
    final target = widget.value!.language.identifier;
    widget.onChanged(null);
    unawaited(_remember(target, visible: false));
  }

  bool get _current =>
      mounted && widget.enabled && ModalRoute.of(context)?.isCurrent == true;

  Future<void> _choose() async {
    if (_choosing) return;
    _revision++;
    setState(() => _choosing = true);
    final l = AppLocalizations.of(context)!;
    final owner = widget.owner;
    final source = practiceTranslationLocale(widget.source);
    final preferences = _preferences;
    try {
      final options = await PracticeTranslationRoute.options(
        source: source,
        canContinue: () => _current,
      );
      if (!mounted || !_current) return;
      if (options.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l.practiceNoTranslationLanguagesFound)),
        );
        return;
      }
      String? saved = widget.value?.language.identifier;
      if (owner != null && saved == null) {
        try {
          saved = await preferences.load(owner, _key);
        } catch (_) {
          // Language selection also works without local storage.
        }
      }
      if (!_current) return;
      final preferred = PracticeTranslationController.matching(options, saved);
      // Only the picker pauses the turn. Translation is never awaited here.
      await widget.pause();
      if (!mounted || !_current) return;
      final language = await showAdaptiveBottomSheet<TranslationLocaleOption>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => PracticeTranslationLanguageSheet(
          options: [?preferred, ...options.where((o) => o != preferred)],
          fallback: false,
          selectedLocale: preferred?.identifier,
        ),
      );
      if (!mounted || !_current || language == null) return;
      if (!language.isInstalled) {
        final confirmed = await showBanteraDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l.quickTranslationDownloadTitle),
            content: Text(l.quickTranslationDownloadBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l.practiceTranslationDownload),
              ),
            ],
          ),
        );
        if (!_current || confirmed != true) return;
      }
      widget.onChanged(
        RolePlayTranslation(
          source: source,
          language: language,
          cache: owner == null ? null : RolePlayTranslationCache(owner),
          initial: widget.value,
        ),
      );
      await _remember(language.identifier, visible: true);
    } on TranslationException {
      if (!mounted || !_current) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l.chatTranslationFailed)));
    } finally {
      if (mounted) setState(() => _choosing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!supportsBuiltInTranslation ||
        widget.source.isEmpty ||
        isMaoriLanguage(widget.source)) {
      return const SizedBox.shrink();
    }
    final l = AppLocalizations.of(context)!;
    final language = widget.value?.language;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          key: const ValueKey('role-translate'),
          tooltip: language == null
              ? l.practiceTranslate
              : '${l.practiceChangeTranslationLanguageTitle} · ${language.displayName}',
          onPressed: widget.enabled && !_choosing ? _choose : null,
          isSelected: language != null,
          icon: const Icon(Icons.translate_rounded),
          selectedIcon: Icon(
            Icons.translate_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        if (language != null)
          IconButton(
            key: const ValueKey('role-hide-translation'),
            tooltip: '${l.mediaHide} · ${language.displayName}',
            onPressed: widget.enabled && !_choosing ? _hide : null,
            icon: const Icon(Icons.visibility_off_outlined),
          ),
      ],
    );
  }
}
