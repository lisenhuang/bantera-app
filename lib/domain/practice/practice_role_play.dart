import 'dart:math' as math;

import '../models/models.dart';
import 'practice_answer_matcher.dart';

const int rolePlayPassPercent = 75;

class RolePlayDialogue {
  RolePlayDialogue._(List<Cue> cues) : cues = List.unmodifiable(cues);

  final List<Cue> cues;

  // Saved long cues have no speaker metadata. The roles represent alternating
  // turns through the existing script, starting with either the first or second cue.
  int roleForCue(int index) => index % 2;

  static final _speakableText = RegExp(r'[\p{L}\p{N}]', unicode: true);

  static RolePlayDialogue? fromMedia(MediaItem media) {
    final hasMedia =
        (media.videoUrl?.trim().isNotEmpty ?? false) ||
        (media.localVideoPath?.trim().isNotEmpty ?? false);
    // Older Practice History entries from Create used a localized upload label
    // even for generated audio. The backend only stores dialogue lines for
    // generated practice audio, so those entries can still use their long cues.
    final hasDialogueSource =
        media.transcriptionSource.trim().toLowerCase() == 'ai generated' ||
        (media.dialogueLines?.isNotEmpty ?? false);
    if (!media.isAudioOnly ||
        !hasDialogueSource ||
        !hasMedia ||
        media.cues.length < 2) {
      return null;
    }
    var previousStartTimeMs = -1;
    for (final cue in media.cues) {
      if (cue.startTimeMs <= previousStartTimeMs ||
          cue.endTimeMs <= cue.startTimeMs ||
          !_speakableText.hasMatch(cue.originalText)) {
        return null;
      }
      previousStartTimeMs = cue.startTimeMs;
    }
    return RolePlayDialogue._(media.cues);
  }
}

int rolePlayMatchPercent(String transcript, String target, String locale) {
  final languageTag = locale.trim().replaceAll('_', '-');
  var expected = PracticeAnswerMatcher.normalisedUnits(target, languageTag);
  final stripFillers = expected.isNotEmpty;
  if (!stripFillers) {
    // A cue can consist of a spoken interjection such as "Hmm."
    expected = PracticeAnswerMatcher.normalisedUnits(
      target,
      languageTag,
      stripEnglishFillers: false,
    );
  }
  final heard = PracticeAnswerMatcher.normalisedUnits(
    transcript,
    languageTag,
    stripEnglishFillers: stripFillers,
  );
  if (expected.isEmpty ||
      heard.isEmpty ||
      heard.length >= 2 * expected.length) {
    return 0;
  }

  // Word error rate (graphemes for scripts handled without spaces). Count each
  // insertion, deletion or replacement once using a rolling edit-distance row.
  var previous = List.generate(expected.length + 1, (index) => index);
  var current = List.filled(expected.length + 1, 0);
  for (var i = 0; i < heard.length; i++) {
    current[0] = i + 1;
    for (var j = 0; j < expected.length; j++) {
      current[j + 1] = heard[i] == expected[j]
          ? previous[j]
          : 1 + math.min(previous[j], math.min(previous[j + 1], current[j]));
    }
    (previous, current) = (current, previous);
  }
  return math.max(0, expected.length - previous.last) * 100 ~/ expected.length;
}
