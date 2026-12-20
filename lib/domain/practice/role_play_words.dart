import 'dart:math' as math;
import 'dart:typed_data';

import 'package:characters/characters.dart';

import '../models/models.dart';
import 'practice_answer_matcher.dart';
import 'practice_role_play.dart';

typedef RoleWord = ({int start, int end, List<String> units});
typedef TimedRange = ({int startMs, int endMs, int start, int end});

/// The displayed score determines whether a turn passes. Recognizing the
/// ending only shortens the wait for a speaker who may still be reading.
class RolePlayReading {
  const RolePlayReading._(this.matches, this.percent, this.hasClearEnding);

  final Set<int> matches;
  final int percent;
  final bool hasClearEnding;

  bool get canAdvance => percent >= rolePlayPassPercent;
}

/// One live recognition request. A recognizer can start reporting only the
/// newest phrase after a pause, without ever finalizing the preceding phrase.
/// Keep the actual speech before that boundary and revise the live tail.
class RolePlayTranscript {
  RolePlayTranscript(this.script, this.history);

  final RolePlayWords script;
  final List<String> history;
  RolePlayWords? _spoken;
  int _liveStart = 0;
  RolePlayReading? _reading;

  String get text => _spoken?.text ?? '';
  List<String> get tokens => _spoken?._units ?? const [];

  RolePlayReading update(String report, {bool isFinal = false}) {
    final next = RolePlayWords(report, script.language);
    final previous = _spoken;
    if (next.words.isEmpty && _reading != null) return _reading!;
    final keep = previous == null ? 0 : _keepBefore(previous, next, isFinal);
    if (keep == null) return _reading!;
    _liveStart = keep;
    if (_liveStart == 0) {
      _spoken = next;
    } else {
      final end = previous!.words[_liveStart - 1].end;
      _spoken = RolePlayWords(
        '${previous.text.substring(0, end)} $report',
        script.language,
      );
    }
    return _reading = script.read([...history, ...tokens]);
  }

  int? _keepBefore(RolePlayWords old, RolePlayWords next, bool isFinal) {
    final before = old.words;
    final after = next.words;
    final matches = _reading!.matches;
    if (before.isEmpty || after.isEmpty || matches.isEmpty) return 0;

    bool same(int i, int j) =>
        before[i].units.join(' ') == after[j].units.join(' ');
    bool sameOpening(int i) =>
        same(i, 0) &&
        (i + 1 == before.length || after.length > 1 && same(i + 1, 1));

    // A full transcript can return after several short updates. Do not
    // splice the start of a new reading onto an abandoned pass.
    final opening = script._openingLength;
    if (sameOpening(0) ||
        (opening != null &&
            next._units.length >= opening &&
            script._startsWithOpening(next._units, 0, opening))) {
      return 0;
    }
    if (sameOpening(_liveStart)) return _liveStart;

    // A rolling window may repeat the previous few words. Replace that
    // overlap, including its spelling/punctuation, instead of scoring it twice.
    var repeatedPartial = false;
    for (var i = 1; i < before.length; i++) {
      var j = i;
      while (j < before.length && j - i < after.length && same(j, j - i)) {
        j++;
      }
      if (j == before.length) return i;
      if (j - i == after.length) repeatedPartial = true;
    }

    // A hesitation or an unfinished sound can be the first update after
    // silence. Keep the preceding phrase, but let the next report replace
    // that tentative sound. Never infer any missing words from the script.
    final live = before.skip(_liveStart).expand((word) => word.units);
    if (!live.any(script._vocabulary.contains)) return _liveStart;
    final through = matches.reduce(math.max);
    final first = next._units.firstWhere(
      script._vocabulary.contains,
      orElse: () => '',
    );
    if (first.isEmpty &&
        (after.length < before.length ||
            next._units.every(RolePlayWords._hesitation.hasMatch))) {
      return before.length;
    }
    final remaining = script.words.skip(through + 1);
    if (remaining.any((word) => word.units.contains(first))) {
      return before.length;
    }
    // A new window can first replay just part of a phrase already heard.
    // Wait for more context on an unfinished line. A final correction wins.
    if (repeatedPartial && !isFinal && !_reading!.hasClearEnding) {
      return null;
    }
    // Earlier positions are revisions of the live tail, not a continuation.
    return _liveStart;
  }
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
    final english = language.toLowerCase().startsWith('en');
    final key = _key(normalized);
    final units =
        english &&
            (normalized.contains(RegExp("['’]")) ||
                normalized.toLowerCase() == 'cannot')
        ? PracticeAnswerMatcher.normalisedUnits(
            normalized,
            language,
            stripEnglishFillers: false,
          )
        : [english ? PracticeAnswerMatcher.normaliseEnglishNumbers(key) : key];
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
      return const RolePlayReading._({}, 0, false);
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
      _hasClearEnding(heard, offset, anchors.reversed),
    );
  }

  // Speech recognition can omit an isolated word entirely. A match on
  // each side establishes progress past it, but it earns no score. Never
  // infer the opening, the ending or a skipped phrase this way.
  bool _hasClearEnding(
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
        return false;
      }
      next = anchor.index + 1;
      cursor = anchor.end;
    }
    if (next == words.length) {
      // The alignment prefers earlier copies. Repeating the last word or
      // phrase still ends the line, but starting a different phrase does not.
      final extra = heard.length - cursor;
      if (extra > _units.length) return false;
      for (var i = 1; i <= extra; i++) {
        if (heard[heard.length - i] != _units[_units.length - i]) {
          return false;
        }
      }
      return true;
    }
    return false;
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
