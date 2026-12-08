import 'package:app/domain/models/models.dart';
import 'package:app/domain/practice/practice_role_play.dart';
import 'package:flutter_test/flutter_test.dart';

Cue _cue(int index, String text, {int durationMs = 800}) => Cue(
  id: 'cue-$index',
  startTimeMs: index * 1000,
  endTimeMs: index * 1000 + durationMs,
  originalText: text,
  translatedText: '',
);

MediaItem _media({
  required List<Cue> cues,
  List<Cue> shortCues = const [],
  List<String>? dialogueLines,
  bool isAudioOnly = true,
  String source = 'AI Generated',
  String? videoUrl = 'https://example.com/audio.m4a',
}) => MediaItem(
  id: 'example',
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

void main() {
  group('RolePlayDialogue', () {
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

  group('rolePlayMatchPercent', () {
    test('ignores case, punctuation, and optional fillers', () {
      expect(rolePlayMatchPercent("Um, I'M here!", 'I am here.', 'en'), 100);
      expect(rolePlayMatchPercent('Hmm.', 'Hmm!', 'en'), 100);
      expect(rolePlayMatchPercent('', 'Hmm!', 'en'), 0);
    });

    test('grades substitutions, omissions, insertions and word order', () {
      const target = 'We can go home.';
      expect(rolePlayMatchPercent('We can go now.', target, 'en'), 75);
      expect(rolePlayMatchPercent('We can go', target, 'en'), 75);
      expect(rolePlayMatchPercent('We can go right home', target, 'en'), 75);
      expect(rolePlayMatchPercent('We go can home', target, 'en'), 50);
      expect(rolePlayMatchPercent(target + target, target, 'en'), 0);
      expect(rolePlayMatchPercent('can', target, 'en'), 25);
      expect(rolePlayPassPercent, 75);
    });

    test('keeps short cues strict and supports compact writing systems', () {
      expect(rolePlayMatchPercent('Fine', 'Find', 'en'), 0);
      expect(rolePlayMatchPercent('我想喝茶。', '我想喝水。', 'zh_TW'), 75);
      expect(rolePlayMatchPercent('ありがとう！', 'ありがとう。', 'ja'), 100);
    });
  });
}
