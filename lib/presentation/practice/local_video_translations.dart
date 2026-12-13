import 'dart:async';

import 'package:uuid/uuid.dart';

import '../../domain/models/models.dart';
import '../../infrastructure/local_practice_repository.dart';
import '../../infrastructure/translation_service.dart';

/// A single worker for the player's long cues. Read the current playhead after
/// each request so seeking does not leave the learner behind a long backlog.
class LocalVideoTranslations {
  LocalVideoTranslations({
    required this.videoId,
    required this.source,
    required this.target,
    required this.cues,
    required this.currentIndex,
    required this.onChanged,
    required this.repository,
  });
  final String videoId;
  final String source;
  final String target;
  final List<Cue> cues;
  final int Function() currentIndex;
  final void Function() onChanged;
  final LocalPracticeRepository repository;
  final texts = <String, String>{};
  final _failed = <String>{};
  String? _request;
  bool _stopped = false;
  bool _running = false;
  bool _loaded = false;

  bool pending(String id) =>
      _running && !_failed.contains(id) && !texts.containsKey(id);

  void stop() {
    _stopped = true;
    final id = _request;
    if (id != null) unawaited(TranslationService.instance.cancelRequest(id));
  }

  Future<void> run({bool retryCurrent = false}) async {
    if (_stopped || cues.isEmpty) return;
    if (retryCurrent) _failed.remove(cues[currentIndex()].id);
    if (_running) return;
    _running = true;
    try {
      if (!_loaded) {
        try {
          final cached = await repository.fetchTranslations(
            id: videoId,
            translatedLanguage: target,
            cueMode: 'long',
          );
          if (_stopped) return;
          texts.addAll(cached);
          if (cached.isNotEmpty) onChanged();
        } catch (_) {
          // An unavailable cache must not block playback or translation.
        }
        _loaded = true;
      }
      final pending = <int>{
        for (int i = 0; i < cues.length; i++)
          if (!texts.containsKey(cues[i].id) && !_failed.contains(cues[i].id))
            i,
      };
      var focus = currentIndex();
      var cursor = focus;
      while (!_stopped && pending.isNotEmpty) {
        final current = currentIndex();
        if (focus != current) {
          focus = current;
          cursor = current;
        }
        while (!pending.remove(cursor)) {
          cursor = (cursor + 1) % cues.length;
        }
        final cue = cues[cursor];
        cursor = (cursor + 1) % cues.length;
        String? text;
        try {
          _request = const Uuid().v4();
          final result = await TranslationService.instance.translateCues(
            sourceLocaleIdentifier: source,
            targetLocaleIdentifier: target,
            cues: [cue],
            requestId: _request,
          );
          text = result[cue.id]?.trim();
        } on TranslationException catch (error) {
          if (error.code != 'translation_failed') return;
        } finally {
          _request = null;
        }
        if (_stopped) return;
        if (text == null || text.isEmpty) {
          _failed.add(cue.id);
          if (currentIndex() == focus) onChanged();
          continue;
        }
        texts[cue.id] = text;
        onChanged();
        try {
          await repository.storeTranslations(
            id: videoId,
            translatedLanguage: target,
            cueMode: 'long',
            translations: {cue.id: text},
            refreshSummaries: false,
          );
        } catch (_) {
          // Keep the in-memory result and retry missing entries on reopening.
        }
      }
    } finally {
      _running = false;
      if (!_stopped) onChanged();
    }
  }
}
