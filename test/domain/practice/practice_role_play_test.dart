import 'package:app/domain/practice/role_play_words.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/domain/practice/practice_role_play.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fixtures/terracotta_dialogue.dart';

Cue _cue(int index, String text, {int durationMs = 800}) => Cue(
  id: 'cue-$index',
  startTimeMs: index * 1000,
  endTimeMs: index * 1000 + durationMs,
  originalText: text,
  translatedText: '',
);

MediaItem _media({
  required List<Cue> cues,
  String id = 'example',
  List<Cue> shortCues = const [],
  List<String>? dialogueLines,
  bool isAudioOnly = true,
  String source = 'AI Generated',
  String? videoUrl = 'https://example.com/audio.m4a',
}) => MediaItem(
  id: id,
  title: 'Example dialogue',
  description: '',
  creator: User(
    id: 'creator',
    displayName: 'Creator',
    avatarUrl: '',
    firstLanguage: 'en',
    learningLanguage: 'en',
    level: '',
  ),
  coverUrl: '',
  videoUrl: videoUrl,
  spokenLanguage: 'English',
  accent: 'en-GB',
  durationMs: 5000,
  cues: cues,
  shortCues: shortCues,
  dialogueLines: dialogueLines,
  hasBackendShortCues: shortCues.isNotEmpty,
  transcriptionSource: source,
  isAudioOnly: isAudioOnly,
);

int rolePlayMatchPercent(String transcript, String target, String locale) {
  final line = RolePlayWords(target, locale);
  return line.percent(line.match(line.heard(transcript)));
}

void main() {
  group('speech results within one microphone session', () {
    RolePlayTranscript live(String text, [String locale = 'en-NZ']) =>
        RolePlayTranscript(RolePlayWords(text, locale), const []);

    test('a hesitation does not erase a phrase or add credit', () {
      final speech = live('We saw 60 lights on 9 January.');
      expect(speech.update('We saw sixty lights').percent, 57);
      expect(speech.update('...').percent, 57);
      expect(speech.update('um').percent, 57);
      expect(speech.update('on').percent, 71);
      expect(speech.update('on eight January').matches, isNot(contains(5)));
      expect(speech.update('on nine January').percent, 100);
      expect(speech.text, 'We saw sixty lights on nine January');
    });

    test(
      'even a single word survives hesitations and a microphone restart',
      () {
        final script = RolePlayWords('Have you seen the lights?', 'en-NZ');
        for (final history in [
          <String>[],
          ['have', 'you'],
        ]) {
          final speech = RolePlayTranscript(script, history);
          final words = ['Have', 'you', 'seen', 'the', 'lights'];
          for (var i = history.length; i < words.length - 1; i++) {
            final heard = speech.update(words[i]);
            expect(heard.matches, hasLength(i + 1));
            final pause = speech.update('um');
            expect(pause.matches, heard.matches);
            expect(pause.hasClearEnding, isFalse);
            expect(pause.canAdvance, i >= 3);
          }
          expect(speech.update('lights', isFinal: true).percent, 100);
          expect(speech.text, words.skip(history.length).join(' '));
        }
      },
    );

    test('missing words stay uncredited and restarting clears the score', () {
      final speech = live('We saw the lake and all the lights in town.');
      speech.update('We saw the lake and all the');
      final skipped = speech.update('town');
      expect(skipped.matches, isNot(contains(7)));
      expect(skipped.percent, 80);
      expect(skipped.hasClearEnding, isFalse);
      expect(skipped.canAdvance, isTrue);
      expect(speech.update('We saw').matches, {0, 1});
      expect(speech.update('in town').canAdvance, isFalse);
    });

    test('a rolling partial can rebuild its overlap one word at a time', () {
      final speech = live('Have you seen the display in Hastings this year?');
      speech.update('Have you seen the display in Hastings');
      for (final partial in ['display', 'display in', 'display in Hastings']) {
        expect(speech.update(partial).percent, 77);
      }
      expect(speech.update('display in Hastings this year').percent, 100);
      expect(speech.tokens, hasLength(9));
      expect(speech.update('Have you').matches, {0, 1});
    });

    test(
      'revisions can correct the live phrase without restoring old errors',
      () {
        final speech = live('We saw the lights by the water.');
        speech.update('We saw the lights');
        speech.update('by the water');
        expect(speech.update('by the wall').percent, 85);
        final shortened = speech.update('by the');
        expect(shortened.hasClearEnding, isFalse);
        expect(shortened.canAdvance, isTrue);
        expect(speech.update('by the water').percent, 100);
        expect(speech.update('We saw the lights by the water.').percent, 100);
        expect(speech.text, 'We saw the lights by the water.');
      },
    );

    test(
      'shared words, repeated reports and compact scripts keep their order',
      () {
        final speech = live('The first show ends. The next one starts.');
        speech.update('The first show ends');
        expect(speech.update('the').percent, 62);
        expect(speech.update('The next').percent, 75);
        expect(speech.update('the next!').percent, 75);
        expect(speech.update('The next one starts').percent, 100);
        final compact = live('我们去湖边看灯吧。', 'zh-CN');
        compact.update('我们去湖边');
        expect(compact.update('湖边看灯').percent, 87);
        expect(compact.update('看灯吧').canAdvance, isTrue);
      },
    );
  });

  group('reading through a complete cue', () {
    const cue =
        'They found a whole suit of armour near the old clay figures in China.';
    const prefix = 'They found a whole suit of armour near the old clay';
    final line = RolePlayWords(cue, 'en-GB');
    RolePlayReading read(String input) => line.read(line.heard(input));

    test('line 5 uses the match score even when the ending is unclear', () {
      final script = RolePlayWords(
        'Is it the oldest full suit of iron armour they have found there?',
        'en-GB',
      );
      const heard = 'Is the oldest full of iron they have found there';
      final reading = script.read(script.heard(heard));
      expect(reading.percent, 76);
      expect(reading.matches, {0, 2, 3, 4, 6, 7, 9, 10, 11, 12});
      expect(reading.hasClearEnding, isTrue);
      expect(reading.canAdvance, isTrue);
      for (final (spoken, score, clearEnding) in [
        (
          'Is it the oldest full suit of iron armour they have found',
          92,
          false,
        ),
        ('Is it the oldest full suit of iron armour they', 76, false),
        ('Is the oldest full of iron they have found', 69, false),
        ('Is the oldest full of iron they have found there is it', 15, false),
        ('Is the oldest full of iron they found there', 69, true),
      ]) {
        final attempt = script.read(script.heard(spoken));
        expect(attempt.percent, score, reason: spoken);
        expect(attempt.hasClearEnding, clearEnding, reason: spoken);
        expect(attempt.canAdvance, score >= 70, reason: spoken);
      }
    });

    test('a high score is distinct from reaching the end', () {
      expect(read(prefix).percent, 78);
      for (final spoken in [
        prefix,
        '$prefix figures in',
        '$prefix figures in um',
        '$prefix figures in in',
        '$prefix figures in they',
        '$prefix old clay old clay',
        '$prefix China',
        'whole suit of armour near the old clay figures in China',
        'They found a whole suit near the old clay figures in China',
        'They found a whole suit of armour near the old clay figures in China they',
      ]) {
        final result = read(spoken);
        expect(result.hasClearEnding, isFalse, reason: spoken);
        expect(result.canAdvance, isTrue, reason: spoken);
      }
      expect(read(cue).hasClearEnding, isTrue);
      expect(read(cue).canAdvance, isTrue);
    });

    test(
      'accepts substitutions and corrections without awarding false matches',
      () {
        final corrected = read(
          'They found a hole whole suit of armor near the old clay figures in China',
        );
        expect(corrected.percent, 92);
        expect(corrected.matches, isNot(contains(6)));
        expect(corrected.hasClearEnding, isTrue);
        expect(corrected.canAdvance, isTrue);
        final last = read('$prefix figures in Chyna');
        expect(last.hasClearEnding, isFalse);
        expect(last.canAdvance, isTrue);
        expect(last.matches, isNot(contains(13)));
      },
    );

    test('an abandoned pass cannot increase the score on the next read', () {
      expect(read('$prefix they found').matches, {0, 1});
      expect(read('$cue they found a').canAdvance, isFalse);
      final reread = read(
        '$prefix they found a red hat made from stone the old clay figures in China',
      );
      expect(reread.percent, lessThan(70));
      expect(reread.canAdvance, isFalse);
      expect(read('$prefix $prefix $cue').canAdvance, isTrue);
      final misheard = read(
        '$prefix day found a hole suit of armour here the gold clay fingers in China',
      );
      expect(misheard.percent, 64);
      expect(misheard.canAdvance, isFalse);
      final interrupted = read(
        '$prefix sorry let me start that again figures in China',
      );
      expect(interrupted.hasClearEnding, isFalse);
      expect(interrupted.canAdvance, isTrue);
    });

    test(
      'an immediate correction or repeat of the ending is still complete',
      () {
        for (final speech in [
          '$cue China',
          '$cue figures in China',
          '$prefix figures in chai China',
        ]) {
          expect(read(speech).canAdvance, isTrue, reason: speech);
        }
      },
    );

    test(
      'repeated phrases, contractions and compact scripts pass on coverage',
      () {
        for (final (target, partial, full, locale) in [
          (
            'I know, I know what you mean.',
            'I know I know what you',
            'I know I know what you mean',
            'en',
          ),
          (
            'We can go home and walk home.',
            'We can go home and walk',
            'We can go home and walk home',
            'en',
          ),
          ("I'll go home now.", 'I will go home', 'I will go home now', 'en'),
          ('我真的非常喜欢你。', '我真的非常喜欢', '我真的非常喜欢你', 'zh-CN'),
          ('ありがとうございます。', 'ありがとうございま', 'ありがとうございます', 'ja-JP'),
        ]) {
          final script = RolePlayWords(target, locale);
          final incomplete = script.read(script.heard(partial));
          expect(incomplete.hasClearEnding, isFalse, reason: target);
          expect(incomplete.canAdvance, isTrue, reason: target);
          expect(
            script.read(script.heard(full)).hasClearEnding,
            isTrue,
            reason: target,
          );
          expect(
            script.read(script.heard(full)).canAdvance,
            isTrue,
            reason: target,
          );
        }
      },
    );
  });

  group('RolePlayDialogue', () {
    Cue fromApi(int i, String text, Object? speaker, Object? turn) {
      final cue = VideoTranscriptCue.fromJson({
        'index': i,
        'text': text,
        'startMs': i * 1000,
        'endMs': i * 1000 + 800,
        'speakerId': speaker,
        'turnId': turn,
      });
      return VideoTranscriptCue.fromJson(cue.toJson()).toCue('cue-$i');
    }

    test('saved speaker IDs keep Maya together even when Speaker 2 opens', () {
      final fragments = [
        fromApi(0, 'I need coffee before work.', 2, 1),
        fromApi(1, "I'm Maya, by the way.", 1, 2),
        fromApi(2, 'I work at the book shop across the street.', 1, 2),
        fromApi(3, 'Nice to meet you, Maya.', 2, 3),
      ];
      final media = _media(
        cues: fragments,
        dialogueLines: fragments.map((c) => c.originalText).toList(),
      );
      final saved = MediaItem.fromJson(media.toJson());
      expect(saved.cues.map((c) => c.speakerId), [2, 1, 1, 2]);
      expect(saved.cues.map((c) => c.turnId), [1, 2, 2, 3]);
      final dialogue = RolePlayDialogue.fromMedia(saved)!;
      expect(dialogue.needsTurnDetection, isFalse);
      expect(dialogue.cues, hasLength(3));
      expect(dialogue.cues.map((c) => c.speakerId), [2, 1, 2]);
      expect(dialogue.cues.map((c) => c.turnId), [1, 2, 3]);
      expect(
        dialogue.cues[1].originalText,
        "I'm Maya, by the way.\n"
        'I work at the book shop across the street.',
      );
      expect(dialogue.cues[1].startTimeMs, 1000);
      expect(dialogue.cues[1].endTimeMs, 2800);
      expect(List.generate(3, dialogue.roleForCue), [0, 1, 0]);
      expect(saved.cues, hasLength(4));
    });

    test('incomplete or conflicting speakers use legacy detection', () {
      for (final middle in [
        fromApi(1, 'More.', null, 1),
        fromApi(1, 'More.', '1', 1),
        fromApi(1, 'More.', 3, 1),
        fromApi(1, 'More.', 1, 2),
        fromApi(1, 'More.', 1, null),
        fromApi(1, 'More.', 1, '1'),
      ]) {
        final media = _media(
          cues: [fromApi(0, 'Hello.', 1, 1), middle, fromApi(2, 'Hi.', 2, 2)],
        );
        expect(RolePlayDialogue.fromMedia(media)!.needsTurnDetection, isTrue);
      }
    });

    test('consistent speakers alone can group a track without turn IDs', () {
      final media = _media(
        cues: [
          fromApi(0, 'Hello.', 1, null),
          fromApi(1, 'More.', 1, null),
          fromApi(2, 'Hi.', 2, null),
        ],
      );
      expect(RolePlayDialogue.fromMedia(media)!.cues, hasLength(2));
    });

    final cues = [
      _cue(0, 'Could you help me, please?'),
      _cue(1, 'Of course. What do you need?'),
      _cue(2, 'I am looking for the train station.'),
    ];

    test('assigns alternating turns through the original long cues', () {
      final dialogue = RolePlayDialogue.fromMedia(
        _media(cues: cues, shortCues: [_cue(0, 'Could you help me')]),
      )!;

      expect(dialogue.cues, orderedEquals(cues));
      expect(List.generate(cues.length, dialogue.roleForCue), [0, 1, 0]);
    });

    test(
      'recognizes generated dialogues in older Practice History entries',
      () {
        final oldSavedMedia = _media(
          cues: cues,
          dialogueLines: cues.map((cue) => cue.originalText).toList(),
          source: 'Your upload',
        ).toJson();

        expect(
          RolePlayDialogue.fromMedia(MediaItem.fromJson(oldSavedMedia))?.cues,
          hasLength(cues.length),
        );
      },
    );

    test('requires generated audio with more than one playable long cue', () {
      expect(RolePlayDialogue.fromMedia(_media(cues: [cues.first])), isNull);
      expect(RolePlayDialogue.fromMedia(_media(cues: [])), isNull);
      expect(
        RolePlayDialogue.fromMedia(_media(cues: cues, source: 'User Upload')),
        isNull,
      );
      expect(
        RolePlayDialogue.fromMedia(_media(cues: cues, isAudioOnly: false)),
        isNull,
      );
      expect(
        RolePlayDialogue.fromMedia(_media(cues: cues, videoUrl: ' ')),
        isNull,
      );
      expect(
        RolePlayDialogue.fromMedia(
          _media(cues: [cues.first, _cue(1, 'Hello.', durationMs: 0)]),
        ),
        isNull,
      );
      expect(
        RolePlayDialogue.fromMedia(_media(cues: [cues.first, _cue(1, '…')])),
        isNull,
      );
      expect(
        RolePlayDialogue.fromMedia(
          _media(cues: [cues.first, _cue(0, 'Hello.')]),
        ),
        isNull,
      );
    });
  });

  test(
    'terracotta army keeps all 19 subtitles in ten complete speaker turns',
    () {
      const fragments = terracottaFragments;
      RolePlayDialogue load({int shift = 0}) => RolePlayDialogue.fromMedia(
        _media(
          id: '455a1d2e-44e7-4284-bce6-35f1f8564db9',
          dialogueLines: fragments.map((f) => f.$3).toList(),
          cues: [
            for (final (start, end, text) in fragments)
              Cue(
                id: '$start',
                startTimeMs: start + shift,
                endTimeMs: end + shift,
                originalText: text,
                translatedText: '',
              ),
          ],
        ),
      )!;
      final lesson = load();
      expect(lesson.needsTurnDetection, isFalse);
      expect(lesson.cues, hasLength(10));
      expect(
        lesson.cues.expand((c) => c.originalText.split('\n')),
        fragments.map((f) => f.$3),
      );
      expect(lesson.cues.last.endTimeMs, 54690);
      for (final (index, fragment) in fragments.indexed) {
        final turn = lesson.cues.indexWhere(
          (c) => c.startTimeMs <= fragment.$1 && c.endTimeMs >= fragment.$2,
        );
        expect(turn, (index + 1) ~/ 2);
        expect(
          lesson.roleForCue(turn),
          int.parse('0110011001100110011'[index]),
        );
      }
      // An edited upload must be analysed again.
      expect(load(shift: 100).needsTurnDetection, isTrue);
    },
  );

  test('merges subtitle fragments only when the entire script aligns', () {
    final media = _media(
      cues: [_cue(0, 'Hello.'), _cue(1, 'How are you?'), _cue(2, 'Fine.')],
      dialogueLines: ['Hello. How are you?', 'Fine.'],
      shortCues: [_cue(0, 'Short')],
    );
    final d = RolePlayDialogue.fromMedia(media)!;
    expect(d.cues.map((c) => c.originalText), ['Hello. How are you?', 'Fine.']);
    expect(d.cues.first.endTimeMs, 1800);
    expect(d.needsTurnDetection, isFalse);
    final legacy = RolePlayDialogue.fromMedia(
      _media(cues: media.cues, dialogueLines: ['Unrelated', 'Fine.']),
    )!;
    expect(legacy.cues, hasLength(3));
    expect(legacy.needsTurnDetection, isTrue);
    expect(
      legacy.group({0, 2000}).cues.first.originalText,
      'Hello.\nHow are you?',
    );
    expect(
      RolePlayDialogue.fromMedia(
        _media(cues: media.cues, dialogueLines: ['Hello. How are you? Fine.']),
      ),
      isNull,
    );
  });

  test(
    'word highlighting keeps punctuation and recovers after missing timing data',
    () {
      final cue = _cue(0, 'Hi, Tom. Hi!');
      final script = RolePlayWords(cue.originalText, 'en');
      final map = script.timed(cue, const [
        WordTiming(word: 'Hi', startMs: 10, endMs: 100),
        WordTiming(word: 'unrelated', startMs: 110, endMs: 200),
        WordTiming(word: 'Tom', startMs: 210, endMs: 300),
        WordTiming(word: 'Hi', startMs: 310, endMs: 400),
      ]);
      expect(map.map((r) => r.start), [0, 4, 9]);
      expect(script.match(script.heard('Hi Hi')), {0, 2});
      expect(script.match(script.heard('Hi')), {0});
      final line = RolePlayWords("I'm on it.", 'en-US');
      expect(line.match(line.heard('I')), isEmpty);
      expect(line.match(line.heard('I am it')), {0, 2});
    },
  );

  group('rolePlayMatchPercent', () {
    test('ignores case, punctuation, and optional fillers', () {
      expect(rolePlayMatchPercent("Um, I'M here!", 'I am here.', 'en'), 100);
      expect(rolePlayMatchPercent('Hmm.', 'Hmm!', 'en'), 100);
      expect(rolePlayMatchPercent('', 'Hmm!', 'en'), 0);
    });

    test(
      'measures ordered coverage without counting fillers or repeated words twice',
      () {
        const target = 'We can go home.';
        expect(rolePlayMatchPercent('We can go now.', target, 'en'), 75);
        expect(rolePlayMatchPercent('We can go', target, 'en'), 75);
        expect(rolePlayMatchPercent('We can go right home', target, 'en'), 100);
        expect(rolePlayMatchPercent('We go can home', target, 'en'), 75);
        expect(rolePlayMatchPercent(target + target, target, 'en'), 100);
        expect(rolePlayMatchPercent('can', target, 'en'), 25);
        expect(rolePlayPassPercent, 70);
      },
    );

    test('keeps short cues strict and supports compact writing systems', () {
      expect(rolePlayMatchPercent('Fine', 'Find', 'en'), 0);
      expect(rolePlayMatchPercent('我想喝茶。', '我想喝水。', 'zh_TW'), 75);
      expect(rolePlayMatchPercent('ありがとう！', 'ありがとう。', 'ja'), 100);
    });
  });
}
