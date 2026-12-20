import 'dart:convert';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';

import '../models/models.dart';

const int rolePlayPassPercent = 70;

class RolePlayDialogue {
  RolePlayDialogue._(
    this.cues,
    this.timings, {
    this.needsTurnDetection = false,
  });

  final List<Cue> cues;
  final List<WordTiming> timings;
  final bool needsTurnDetection;
  // The choices are "Speak first" and "Speak second". After grouping,
  // each turn is a change between the two voices, even if Speaker 2 opens.
  int roleForCue(int index) => index % 2;

  static Set<int>? _speakerStarts(List<Cue> cues) {
    final starts = <int>{};
    final hasTurnIds = cues.any((cue) => cue.turnId != null);
    int? previous;
    for (final cue in cues) {
      final speaker = cue.speakerId;
      if (speaker != 1 && speaker != 2) return null;
      if (speaker != previous) starts.add(cue.startTimeMs);
      if (hasTurnIds && cue.turnId != starts.length) return null;
      previous = speaker;
    }
    return starts.length >= 2 ? starts : null;
  }

  static final _speakableText = RegExp(r'[\p{L}\p{N}]', unicode: true);

  // Verified changes on legacy recordings where both tracks contain
  // sentence fragments. Never reuse these times after a transcript edit.
  static const _verifiedTracks = {
    '455a1d2e-44e7-4284-bce6-35f1f8564db9': (
      digest:
          '6afbf3d256201e2b68803c7585238f408273f761bc3673dd85a1953985d390c8',
      starts: {0, 5750, 12150, 17850, 23450, 28450, 34050, 39450, 44850, 49750},
    ),
    'af372747-2d8d-4fb9-aa0a-fcd95c04e513': (
      digest:
          'c43927815b573391a4e72c5d6ffb7539bf5c87f4417aa18b6227a12323e029e5',
      starts: {
        0,
        8150,
        17950,
        28150,
        37950,
        47350,
        59350,
        69550,
        78350,
        89250,
        101150,
        108650,
        121750,
        130050,
        138850,
        149350,
        161550,
        170250,
        182450,
        190550,
        202150,
        211450,
        222650,
        230850,
      },
    ),
  };

  static RolePlayDialogue? fromMedia(MediaItem media) {
    if (!media.isAudioOnly ||
        (media.videoUrl?.trim().isEmpty ?? true) &&
            (media.localVideoPath?.trim().isEmpty ?? true) ||
        media.transcriptionSource.trim().toLowerCase() != 'ai generated' &&
            (media.dialogueLines?.isEmpty ?? true)) {
      return null;
    }
    final cues = media.cues
        .where((c) => c.originalText.trim().isNotEmpty)
        .toList();
    if (cues.length < 2) return null;
    var previous = -1;
    for (final cue in cues) {
      if (cue.startTimeMs <= previous ||
          cue.endTimeMs <= cue.startTimeMs ||
          !_speakableText.hasMatch(cue.originalText)) {
        return null;
      }
      previous = cue.startTimeMs;
    }
    final source = RolePlayDialogue._(
      List.unmodifiable(cues),
      media.wordTiming ?? const [],
      needsTurnDetection: cues.length > 2,
    );
    final speakerStarts = _speakerStarts(cues);
    if (speakerStarts != null) {
      return source.group(speakerStarts, preserveSpeakers: true);
    }
    final verified = _verifiedTracks[media.id];
    if (verified != null) {
      final track = [
        for (final c in media.cues)
          [c.startTimeMs, c.endTimeMs, c.originalText],
      ];
      if (sha256.convert(utf8.encode(jsonEncode(track))).toString() ==
          verified.digest) {
        return source.group(verified.starts);
      }
    }
    final lines = media.dialogueLines
        ?.where((line) => line.trim().isNotEmpty)
        .toList();
    if (lines == null || lines.isEmpty || lines.length >= cues.length) {
      return source;
    }
    // Trust the script only if it accounts for every subtitle in order.
    String compact(String s) => s.replaceAll(RegExp(r'\s+'), '');
    final starts = <int>{};
    var index = 0;
    for (final line in lines) {
      if (index == cues.length) return source;
      starts.add(cues[index].startTimeMs);
      final target = compact(line);
      var offset = 0;
      while (offset < target.length && index < cues.length) {
        final fragment = compact(cues[index++].originalText);
        if (!target.startsWith(fragment, offset)) return source;
        offset += fragment.length;
      }
      if (offset != target.length) return source;
    }
    if (index != cues.length) return source;
    return starts.length < 2 ? null : source.group(starts, lines: lines);
  }

  RolePlayDialogue group(
    Set<int> starts, {
    List<String>? lines,
    bool preserveSpeakers = false,
  }) {
    final turns = <Cue>[];
    var first = 0;
    for (var i = 1; i <= cues.length; i++) {
      if (i < cues.length && !starts.contains(cues[i].startTimeMs)) continue;
      final start = cues[first];
      final end = cues[i - 1].endTimeMs;
      turns.add(
        Cue(
          id: start.id,
          speakerId: preserveSpeakers ? start.speakerId : null,
          turnId: preserveSpeakers ? start.turnId : null,
          startTimeMs: start.startTimeMs,
          endTimeMs: i == cues.length
              ? end
              : math.min(end, cues[i].startTimeMs),
          originalText:
              lines?[turns.length] ??
              cues.getRange(first, i).map((c) => c.originalText).join('\n'),
          translatedText: '',
        ),
      );
      first = i;
    }
    return RolePlayDialogue._(List.unmodifiable(turns), timings);
  }
}
