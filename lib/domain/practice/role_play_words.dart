import 'dart:math' as math;
import 'dart:typed_data';

import 'package:characters/characters.dart';

import '../models/models.dart';
import 'practice_answer_matcher.dart';
import 'practice_role_play.dart';

typedef RoleWord = ({int start, int end, List<String> units});
typedef TimedRange = ({int startMs, int endMs, int start, int end});

enum _Ending { incomplete, exact, substitution }

/// A score describes the words that turned green. Finishing also requires
/// evidence of reading through the line in the current pass.
class RolePlayReading {
  const RolePlayReading._(this.matches, this.percent, this._ending);

  final Set<int> matches;
  final int percent;
  final _Ending _ending;

  bool canAdvance({required bool finalResult}) =>
      percent >= rolePlayPassPercent &&
      (_ending == _Ending.exact ||
          (finalResult && _ending == _Ending.substitution));
}

/// Offsets refer to the original script, never the recognizer's spelling.
class RolePlayWords {
  RolePlayWords(this.text, String locale)
    : language = locale.replaceAll('_', '-') {
    final compact = const {
      'zh',
      'yue',
      'ja',
      'ko',
      'th',
      'km',
      'lo',
      'my',
    }.contains(language.split('-').first.toLowerCase());
    for (final m in _word.allMatches(text)) {
      final word = m.group(0)!;
      if (compact && _nonLatin.hasMatch(word)) {
        var start = m.start;
        for (final letter in word.characters) {
          _add(letter, start);
          start += letter.length;
        }
      } else {
        _add(word, m.start);
      }
    }
  }

  final String text;
  final String language;
  final words = <RoleWord>[];
  static final _word = RegExp(
    r"[\p{L}\p{N}][\p{L}\p{M}\p{N}]*(?:['’ʼ][\p{L}\p{M}\p{N}]+)*",
    unicode: true,
  );
  static final _nonLatin = RegExp(r'[^\u0000-\u024f]');
  static final _strip = RegExp(r'[^\p{L}\p{N}\p{M}]', unicode: true);
  static String _key(String s) => s.toLowerCase().replaceAll(_strip, '');

  void _add(String word, int start) {
    final normalized = word.replaceAll('ʼ', "'");
    final units =
        language.toLowerCase().startsWith('en') &&
            (normalized.contains(RegExp("['’]")) ||
                normalized.toLowerCase() == 'cannot')
        ? PracticeAnswerMatcher.normalisedUnits(
            normalized,
            language,
            stripEnglishFillers: false,
          )
        : [_key(normalized)];
    if (units.isNotEmpty && units.first.isNotEmpty) {
      words.add((start: start, end: start + word.length, units: units));
    }
  }

  List<String> heard(String transcript) =>
      RolePlayWords(transcript, language).words.expand((w) => w.units).toList();

  late final _units = words.expand((word) => word.units).toList();
  late final _vocabulary = _units.toSet();
  int get historyLimit => math.max(12, _units.length * 3);

  // Wait for a distinctive opening phrase before rewinding. In particular
  // "I know, I know what you mean" isn't a restart at the second "I know".
  late final int? _openingLength = _distinctOpening(const [2, 3, 4]);
  late final int? _approximateLength = _distinctOpening(const [
    6,
    5,
    4,
  ], approximate: true);

  int? _distinctOpening(List<int> lengths, {bool approximate = false}) {
    outer:
    for (final size in lengths) {
      if (size > _units.length) continue;
      for (var i = 1; i + size <= _units.length; i++) {
        if (_startsWithOpening(_units, i, size, approximate: approximate)) {
          continue outer;
        }
      }
      return size;
    }
    return null;
  }

  bool _startsWithOpening(
    List<String> tokens,
    int offset,
    int size, {
    bool approximate = false,
  }) {
    var errors = approximate ? size ~/ 3 : 0;
    for (var i = 0; i < size; i++) {
      if (tokens[offset + i] == _units[i]) continue;
      if (errors == 0) return false;
      errors--;
    }
    return true;
  }

  int _currentStart(List<String> tokens) {
    final start = math.max(0, tokens.length - historyLimit);
    final exact = _openingLength;
    final near = _approximateLength;
    for (var i = tokens.length - 2; i > start; i--) {
      if (exact != null &&
          i + exact <= tokens.length &&
          _startsWithOpening(tokens, i, exact)) {
        return i;
      }
      // A new attempt may get the first word wrong. Require a longer,
      // distinctive sequence before letting an imperfect opening rewind.
      if (near != null &&
          i >= start + 2 &&
          i + near <= tokens.length &&
          _startsWithOpening(tokens, i, near, approximate: true)) {
        return i;
      }
    }
    return start;
  }

  static final _hesitation = RegExp(r'^(?:u+h+|u+m+|e+r+m*|h+m+|ah+|嗯+|呃+)$');

  // Ordered coverage like the website. A contraction earns one highlight only
  // after all its words match. One spoken word cannot fill two positions.
  Set<int> match(List<String> heard) => read(heard).matches;

  RolePlayReading read(List<String> heard) {
    if (words.isEmpty || heard.isEmpty) {
      return const RolePlayReading._({}, 0, _Ending.incomplete);
    }
    final offset = _currentStart(heard);
    final width = heard.length - offset + 1;
    final moves = Uint8List(words.length * width);
    var previous = Uint32List(width);
    var current = Uint32List(width);
    for (var i = 0; i < words.length; i++) {
      final tokens = words[i].units;
      for (var j = 1; j < width; j++) {
        final first = j - tokens.length;
        var matches = first >= 0;
        for (var k = 0; matches && k < tokens.length; k++) {
          matches = tokens[k] == heard[offset + first + k];
        }
        final score = matches ? previous[first] + 1 : 0;
        if (score > previous[j] && score > current[j - 1]) {
          current[j] = score;
          moves[i * width + j] = 2;
        } else if (current[j - 1] > previous[j]) {
          current[j] = current[j - 1];
          moves[i * width + j] = 1;
        } else {
          current[j] = previous[j];
        }
      }
      (previous, current) = (current, previous);
    }
    final found = <int>{};
    final anchors = <({int index, int start, int end})>[];
    for (int i = words.length - 1, j = width - 1; i >= 0 && j > 0;) {
      final move = moves[i * width + j];
      if (move == 1) {
        j--;
        continue;
      }
      if (move == 2) {
        found.add(i);
        final end = offset + j;
        anchors.add((index: i, start: end - words[i].units.length, end: end));
        j -= words[i].units.length;
      }
      i--;
    }
    return RolePlayReading._(
      found,
      percent(found),
      _ending(heard, offset, anchors.reversed),
    );
  }

  // Speech recognition can omit an isolated word entirely. A match on
  // each side establishes progress past it, but it earns no score. Never
  // infer the opening, the ending or a skipped phrase this way.
  _Ending _ending(
    List<String> heard,
    int offset,
    Iterable<({int index, int start, int end})> anchors,
  ) {
    var next = 0;
    var cursor = offset;
    final maxErrors = words.length * (100 - rolePlayPassPercent) ~/ 100;
    for (final anchor in anchors) {
      var gap = anchor.index - next;
      var unrelated = 0;
      for (var i = cursor; i < anchor.start; i++) {
        if (_hesitation.hasMatch(heard[i]) ||
            (i != offset && heard[i] == heard[i - 1])) {
          continue;
        }
        if (!_vocabulary.contains(heard[i])) unrelated++;
        gap--;
      }
      // An isolated match (e.g. "is" in a later clause) may be too far
      // ahead. Keep the last reliable position until a subsequent anchor
      // has enough speech to account for the entire intervening gap.
      final isolatedOmission = next > 0 && gap == 1;
      if (gap > 0 && !isolatedOmission) continue;
      // Don't splice an abandoned first half onto a later ending across
      // a stretch of unrelated speech longer than the error allowance.
      if (next > 0 && unrelated > math.max(2, maxErrors)) {
        return _Ending.incomplete;
      }
      next = anchor.index + 1;
      cursor = anchor.end;
    }
    if (next == words.length) {
      // The alignment prefers earlier copies. Repeating the last word or
      // phrase still ends the line, but starting a different phrase does not.
      final extra = heard.length - cursor;
      if (extra > _units.length) return _Ending.incomplete;
      for (var i = 1; i <= extra; i++) {
        if (heard[heard.length - i] != _units[_units.length - i]) {
          return _Ending.incomplete;
        }
      }
      return _Ending.exact;
    }

    // A misrecognized last word is plausible only after the penultimate
    // anchor and a finalized, new word. Never treat silence, a repetition,
    // or the start of another read as that word.
    if (next > 0 &&
        next == words.length - 1 &&
        cursor + 1 == heard.length &&
        !_hesitation.hasMatch(heard.last) &&
        !_vocabulary.contains(heard.last)) {
      return _Ending.substitution;
    }
    return _Ending.incomplete;
  }

  int percent(Set<int> found) =>
      words.isEmpty ? 0 : found.length * 100 ~/ words.length;

  // Index punctuation-free text back to the original UTF-16 character ranges.
  // This handles timing units split across contractions or spanning CJK words.
  List<TimedRange> timed(Cue cue, List<WordTiming> timings) {
    final source = StringBuffer();
    final starts = <int>[], ends = <int>[];
    for (final w in words) {
      final key = _key(text.substring(w.start, w.end));
      source.write(key);
      starts.addAll(List.filled(key.length, w.start));
      ends.addAll(List.filled(key.length, w.end));
    }
    final compact = source.toString();
    final result = <TimedRange>[];
    var cursor = 0;
    for (final unit in timings.expand(
      (w) => w.parts?.isNotEmpty == true ? w.parts! : [w],
    )) {
      if (unit.startMs < cue.startTimeMs ||
          unit.startMs >= cue.endTimeMs ||
          unit.endMs <= unit.startMs) {
        continue;
      }
      final key = _key(unit.word);
      if (key.isEmpty) continue;
      final index = compact.indexOf(key, cursor);
      if (index < 0) continue;
      cursor = index + key.length;
      result.add((
        startMs: unit.startMs,
        endMs: unit.endMs,
        start: starts[index],
        end: ends[cursor - 1],
      ));
    }
    return result;
  }
}
