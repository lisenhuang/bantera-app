import 'dart:async';
import 'dart:io';

import 'package:app/core/word_activity_notifier.dart';
import 'package:app/core/apple_system_version.dart';
import 'package:flutter/services.dart';
import 'package:app/core/daily_goal_celebration.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/domain/practice/practice_role_play.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:app/infrastructure/role_play_history.dart';
import 'package:app/l10n/app_localizations_en.dart';
import 'package:app/presentation/practice/practice_role_play_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fixtures/terracotta_dialogue.dart';

const _script = [
  'Please bring your umbrella.',
  'It might rain later.',
  'I will bring mine.',
  'See you outside soon.',
];
final _l10n = AppLocalizationsEn();

class _Activity extends Fake implements WordActivityNotifier {
  @override
  String? accountId = 'learner';
  int spoken = 0;
  int listened = 0;
  int syncs = 0;
  final owners = <String?>{};
  final languages = <String?>{};

  @override
  Future<void> record({
    int listened = 0,
    int spoken = 0,
    String? ownerId,
    DateTime? at,
    String? language,
    String? speechEventId,
  }) async {
    owners.add(ownerId);
    languages.add(language);
    if (ownerId != accountId) return;
    this.spoken += spoken;
    this.listened += listened;
  }

  @override
  Future<void> syncForLeaderboard() async {
    syncs++;
  }
}

class _SavedSession extends Fake implements RolePlayHistory {
  @override
  String get owner => 'learner';
  final draft = _Draft();
  @override
  Future<RolePlayDraft> begin() async => draft;
  @override
  Future<List<RolePlayRecording>> list() async => [
    if (draft.result != null) draft.result!,
  ];
}

class _Draft extends Fake implements RolePlayDraft {
  RolePlayRecording? result;
  Completer<void>? pending;
  bool failOnce = false;
  @override
  String nextTake(int index, {required bool continuing}) =>
      '/temporary/$index.caf';
  @override
  Future<RolePlayRecording> save(
    List<Cue> cues,
    int role,
    Set<int> skipped,
  ) async {
    if (failOnce) {
      failOnce = false;
      throw const FileSystemException('Save failed');
    }
    await pending?.future;
    return result = RolePlayRecording(
      Directory('/saved'),
      DateTime(2026, 12, 13, 9, 30),
      role,
      cues,
      skipped,
    );
  }
}

class _DialogueAudio {
  final activity = _Activity();
  final paths = <String?>[];
  final events = <String>[];
  final sessions = <void Function(String, bool)>[];
  final playedCues = <({String id, int? nextCueStartMs})>[];
  final lineEndings = <Completer<void>>[];
  Completer<void>? pendingRelease;
  bool ready = true;
  final capture = <void Function(bool)>[];
  final ends = <void Function(String?)>[];

  Future<void> listen({
    required String locale,
    String? recordingPath,
    required void Function(String transcript, bool isFinal) onResult,
    required void Function(String? error) onEnd,
    required void Function(bool active) onCapture,
  }) async {
    paths.add(recordingPath);
    events.add('listen $locale');
    sessions.add(onResult);
    capture.add(onCapture);
    ends.add(onEnd);
    if (ready) onCapture(true);
  }

  Future<void> cancelListening() async {
    events.add('release microphone');
    await pendingRelease?.future;
  }

  Future<void> playCue(Cue cue, {int? nextCueStartMs}) {
    events.add('play ${cue.id}');
    playedCues.add((id: cue.id, nextCueStartMs: nextCueStartMs));
    final lineEnding = Completer<void>();
    lineEndings.add(lineEnding);
    return lineEnding.future;
  }

  Future<void> stopPlayback() async {
    events.add('stop playback');
  }
}

PracticeRolePlayScreen _screen(
  _DialogueAudio audio, {
  Stream<Duration>? positions,
  RolePlayHistory? history,
  List<String> lines = _script,
  Future<Set<int>?> Function(List<Cue>)? detectTurns,
}) {
  final media = MediaItem.fromJson({
    'videoUrl': 'https://example.com/dialogue.m4a',
    'isAudioOnly': true,
    'transcriptionSource': 'AI Generated',
    'wordTiming': [
      {'word': 'Please', 'startMs': 100, 'endMs': 350},
      {'word': 'bring', 'startMs': 400, 'endMs': 700},
    ],
    'cues': [
      for (final (index, line) in lines.indexed)
        {
          'id': '$index',
          'startTimeMs': index * 1500,
          'endTimeMs': index * 1500 + 1000,
          'originalText': line,
        },
    ],
  });
  return PracticeRolePlayScreen(
    activity: audio.activity,
    history: history,
    dialogue: RolePlayDialogue.fromMedia(media)!,
    locale: 'en-NZ',
    positions: positions,
    detectTurns: detectTurns,
    listen: audio.listen,
    cancelListening: audio.cancelListening,
    playCue: audio.playCue,
    stopPlayback: audio.stopPlayback,
  );
}

MaterialApp _app(
  Widget home, {
  GlobalKey<NavigatorState>? navigatorKey,
  bool reduceMotion = true,
}) {
  return MaterialApp(
    navigatorKey: navigatorKey,
    locale: const Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(
        size: const Size(800, 600),
        disableAnimations: reduceMotion,
      ),
      child: home,
    ),
  );
}

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

List<Offset> _positions(WidgetTester tester, String text) {
  final paragraph = tester.renderObject<RenderParagraph>(find.text(text));
  return [
    for (var i = 0; i <= text.length; i++)
      paragraph.getOffsetForCaret(TextPosition(offset: i), Rect.zero),
  ];
}

void _checkHighlightMetrics(WidgetTester tester, String text) {
  final label = tester.widget<Text>(find.text(text));
  final spans = (label.textSpan! as TextSpan).children!.whereType<TextSpan>();
  final highlights = spans.where((s) => s.style?.backgroundColor != null);
  expect(highlights, isNotEmpty);
  for (final span in highlights) {
    final style = label.style!.merge(span.style);
    expect(style.fontWeight, label.style!.fontWeight);
    expect(style.fontSize, label.style!.fontSize);
    expect(style.letterSpacing, label.style!.letterSpacing);
  }
}

void main() {
  testWidgets('paused on terracotta line 1, all ten turns translate serially', (
    tester,
  ) async {
    translationCapabilityForTesting = true;
    addTearDown(() => translationCapabilityForTesting = null);
    final audio = _DialogueAudio();
    audio.activity.accountId = null;
    final fragments = terracottaFragments.map((f) => f.$3).toList();
    const starts = [0, 1, 3, 5, 7, 9, 11, 13, 15, 17];
    final requests = <String>[];
    final replies = <Completer<String>>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('bantera/translation'),
      (call) async {
        if (call.method == 'getSupportedTranslationLocales') {
          return [
            {'identifier': 'fr', 'displayName': 'French', 'isInstalled': true},
          ];
        }
        if (call.method == 'cancelTranslation') return null;
        final input = ((call.arguments as Map)['cues'] as List).single as Map;
        requests.add(input['text'] as String);
        final reply = Completer<String>();
        replies.add(reply);
        return [
          {'id': input['id'], 'translatedText': await reply.future},
        ];
      },
    );
    await tester.pumpWidget(
      _app(
        _screen(
          audio,
          lines: fragments,
          detectTurns: (_) async => {for (final i in starts) i * 1500},
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _tap(tester, _l10n.rolePlaySecondRole);
    await tester.ensureVisible(find.text(_l10n.rolePlayStart));
    await _tap(tester, _l10n.rolePlayStart);
    await tester.tap(find.byKey(const ValueKey('role-translate')));
    await tester.pumpAndSettle();
    await _tap(tester, 'French');
    for (var i = 0; i < starts.length; i++) {
      expect(
        replies,
        hasLength(i + 1),
        reason: 'Only cue ${i + 1} should be pending',
      );
      final end = i + 1 == starts.length ? fragments.length : starts[i + 1];
      expect(requests[i], fragments.sublist(starts[i], end).join('\n'));
      expect(find.text('Line 1 of 10'), findsOneWidget);
      expect(find.text(_l10n.continueLabel), findsOneWidget);
      expect(find.byType(BottomSheet), findsNothing);
      replies[i].complete('Ligne ${i + 1}');
      await tester.pumpAndSettle();
      expect(find.text('Ligne ${i + 1}'), findsOneWidget);
    }
    expect(requests, hasLength(10));
    expect(audio.playedCues, hasLength(1));
    expect(audio.sessions, isEmpty);
  });

  testWidgets('can start, speak and skip while translations are pending', (
    tester,
  ) async {
    translationCapabilityForTesting = true;
    addTearDown(() => translationCapabilityForTesting = null);
    final audio = _DialogueAudio();
    audio.activity.accountId = null;
    final requests = <String>[];
    final answers = <Completer<List<Map<String, String>>>>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('bantera/translation'),
      (call) async {
        if (call.method == 'getSupportedTranslationLocales') {
          return [
            {'identifier': 'fr', 'displayName': 'French', 'isInstalled': true},
          ];
        }
        if (call.method == 'cancelTranslation') return null;
        final input = ((call.arguments as Map)['cues'] as List).single as Map;
        requests.add(input['text'] as String);
        final answer = Completer<List<Map<String, String>>>();
        answers.add(answer);
        return answer.future;
      },
    );
    await tester.pumpWidget(_app(_screen(audio)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('role-translate')));
    await tester.pumpAndSettle();
    await _tap(tester, 'French');
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text(_l10n.practiceTranslating), findsNothing);
    expect(requests, [_script.first]);
    await tester.ensureVisible(find.text(_l10n.rolePlayStart));
    await _tap(tester, _l10n.rolePlayStart);
    expect(audio.sessions, hasLength(1));
    audio.sessions.single('Please bring', false);
    await tester.pump();
    expect(find.text(_script.first), findsOneWidget);
    expect(requests, [_script.first]);
    answers.first.complete([
      {'id': '0', 'translatedText': 'Prenez votre parapluie.'},
    ]);
    await tester.pumpAndSettle();
    expect(find.text('Prenez votre parapluie.'), findsOneWidget);
    expect(requests, _script.take(2).toList());
    await _tap(tester, _l10n.rolePlaySkip);
    expect(audio.playedCues.single.id, '1');
    expect(requests, hasLength(2));
    audio.lineEndings.single.complete();
    await tester.pumpAndSettle();
    expect(audio.sessions, hasLength(2));
    expect(requests, _script.take(3).toList());
    answers[1].complete([
      {'id': '1', 'translatedText': 'Stale response'},
    ]);
    answers[2].complete([
      {'id': '2', 'translatedText': 'Je prendrai le mien.'},
    ]);
    await tester.pumpAndSettle();
    expect(find.text('Stale response'), findsNothing);
    expect(find.text('Je prendrai le mien.'), findsOneWidget);
    expect(requests, _script);
    await tester.tap(find.byKey(const ValueKey('role-hide-translation')));
    await tester.pump();
    answers.last.complete([
      {'id': '3', 'translatedText': 'Hidden response'},
    ]);
    await tester.pumpAndSettle();
    expect(find.text('Hidden response'), findsNothing);
    expect(audio.sessions, hasLength(2));
  });

  testWidgets(
    'translate grouped turns, switch, cancel a download and hide without changing speech',
    (tester) async {
      translationCapabilityForTesting = true;
      addTearDown(() => translationCapabilityForTesting = null);
      final audio = _DialogueAudio();
      audio.activity.accountId = null;
      final batches = <List<String>>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('bantera/translation'),
        (call) async {
          final args = call.arguments as Map;
          expect(args['sourceLocaleIdentifier'], 'en-NZ');
          if (call.method == 'getSupportedTranslationLocales') {
            return [
              {
                'identifier': 'fr',
                'displayName': 'French',
                'isInstalled': true,
              },
              {
                'identifier': 'ja',
                'displayName': 'Japanese',
                'isInstalled': true,
              },
              {
                'identifier': 'de',
                'displayName': 'German',
                'isInstalled': false,
              },
            ];
          }
          expect(call.method, 'translateTranscriptCues');
          final input = args['cues'] as List;
          batches.add([for (final c in input) c['text'] as String]);
          return [
            for (final c in input)
              {
                'id': c['id'],
                'translatedText':
                    "${args['targetLocaleIdentifier']}-${c['id']}",
              },
          ];
        },
      );
      await tester.pumpWidget(
        _app(_screen(audio, detectTurns: (_) async => {0, 3000})),
      );
      await tester.pumpAndSettle();
      final translate = find.byKey(const ValueKey('role-translate'));
      await tester.tap(translate);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'fren');
      await tester.pumpAndSettle();
      expect(find.text('Japanese'), findsNothing);
      await _tap(tester, 'French');
      expect(batches, [
        [_script.take(2).join('\n')],
        [_script.skip(2).join('\n')],
      ]);
      expect(find.text('fr-0'), findsOneWidget);
      expect(find.text('fr-1'), findsOneWidget);
      await tester.ensureVisible(find.text(_l10n.rolePlayStart));
      await _tap(tester, _l10n.rolePlayStart);
      expect(audio.events, contains('listen en-NZ'));
      expect(find.text('fr-1'), findsOneWidget);
      audio.sessions.single('Please bring', false);
      await tester.pump();
      await tester.tap(translate);
      await tester.pumpAndSettle();
      expect(audio.events, contains('release microphone'));
      await _tap(tester, 'Japanese');
      expect(find.text('ja-0'), findsOneWidget);
      expect(find.text('fr-0'), findsNothing);
      expect(find.text(_script.take(2).join('\n')), findsOneWidget);
      expect(audio.sessions, hasLength(1));
      await tester.tap(translate);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('German'));
      await tester.tap(find.text('German'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text(_l10n.quickTranslationDownloadTitle), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text(_l10n.cancel),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('ja-0'), findsOneWidget);
      expect(batches, hasLength(4));
      await tester.tap(find.byKey(const ValueKey('role-hide-translation')));
      await tester.pumpAndSettle();
      expect(find.text('ja-0'), findsNothing);
      await tester.tap(find.byIcon(Icons.play_arrow_rounded));
      await tester.pump();
      expect(audio.sessions, hasLength(2));
      expect(audio.events.last, 'listen en-NZ');
      expect(audio.playedCues, isEmpty);
    },
  );

  testWidgets('unsupported devices keep the original role-play screen', (
    tester,
  ) async {
    translationCapabilityForTesting = false;
    addTearDown(() => translationCapabilityForTesting = null);
    await tester.pumpWidget(_app(_screen(_DialogueAudio())));
    expect(find.byKey(const ValueKey('role-translate')), findsNothing);
    expect(find.text(_l10n.rolePlayStart), findsOneWidget);
  });

  const question =
      'Is it the oldest full suit of iron armour they have found there?';
  const recognized = 'Is the oldest full of iron they have found there';

  testWidgets(
    'line 5 advances once at 76% even with repeated partial reports',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, lines: const [question, 'Yes, it is.'])),
      );
      await _tap(tester, _l10n.rolePlayStart);
      final report = audio.sessions.single;
      report(recognized, false);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text(_l10n.rolePlayMatch(76)), findsOneWidget);
      expect(audio.playedCues, isEmpty);
      report('$recognized?', false);
      await tester.pump(const Duration(milliseconds: 450));
      expect(audio.playedCues.single.id, '1');
      report(recognized, true);
      await tester.pumpAndSettle();
      expect(audio.playedCues, hasLength(1));
      expect(audio.activity.spoken, 10);
    },
  );

  testWidgets(
    'learner highlights and turn changes keep every character in place',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(402, 874));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, lines: const [question, 'Yes, it is.'])),
      );
      await _tap(tester, _l10n.rolePlayStart);
      final before = _positions(tester, question);
      expect(before.last.dy, greaterThan(before.first.dy));
      for (final partial in [
        'Is the oldest',
        'Is the oldest full of iron',
        recognized,
      ]) {
        audio.sessions.single(partial, false);
        await tester.pump();
        _checkHighlightMetrics(tester, question);
        expect(_positions(tester, question), before);
      }
      audio.sessions.single(recognized, true);
      await tester.pumpAndSettle();
      expect(audio.playedCues.single.id, '1');
      expect(_positions(tester, question), before);
    },
  );

  testWidgets(
    'credits actual speech once and separates partner audio on replay',
    (tester) async {
      final audio = _DialogueAudio();
      final counts = audio.activity;
      await tester.pumpWidget(
        _app(_screen(audio, lines: _script.take(2).toList())),
      );
      await _tap(tester, _l10n.rolePlayStart);
      final result = audio.sessions.single;
      result('Please', false);
      result('Please bring that', false);
      result('Please bring an umbrella', true);
      result(_script.first, true);
      await tester.pumpAndSettle();
      expect(counts.spoken, 4);
      expect(counts.listened, 0);
      audio.lineEndings.single.complete();
      await tester.pumpAndSettle();
      expect(counts.listened, 4);
      expect(counts.syncs, 1);
      expect(counts.owners, {'learner'});
      expect(counts.languages, {'en-NZ'});
      expect(find.text(_l10n.rolePlayCongratulations), findsOneWidget);
      expect(find.text('4'), findsNWidgets(2));
      await _tap(tester, _l10n.rolePlayReplay);
      await _tap(tester, _l10n.rolePlayStart);
      audio.sessions.last(_script.first, true);
      await tester.pumpAndSettle();
      await _tap(tester, _l10n.rolePlaySkip);
      expect(counts.spoken, 8);
      expect(counts.listened, 4);
      expect(find.text('4'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
      expect(find.text(_l10n.rolePlaySkipped), findsOneWidget);
    },
  );

  testWidgets('interrupted partner playback credits only words already heard', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    final positions = StreamController<Duration>.broadcast();
    addTearDown(positions.close);
    await tester.pumpWidget(_app(_screen(audio, positions: positions.stream)));
    await _tap(tester, _l10n.rolePlaySecondRole);
    await _tap(tester, _l10n.rolePlayStart);
    positions.add(const Duration(milliseconds: 420));
    positions.add(const Duration(milliseconds: 460));
    await tester.pump();
    await _tap(tester, _l10n.rolePlaySkip);
    audio.lineEndings.single.complete();
    await tester.pumpAndSettle();
    expect(audio.activity.listened, 1);
    expect(audio.activity.spoken, 0);
    audio.activity.accountId = 'someone else';
    audio.sessions.single(_script[1], true);
    await tester.pumpAndSettle();
    expect(audio.activity.spoken, 0);
  });

  testWidgets('new speech can revise a passing score before the handoff', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    const line = 'A small yellow bird flew over my house this morning.';
    await tester.pumpWidget(_app(_screen(audio, lines: const [line, 'Yes.'])));
    await _tap(tester, _l10n.rolePlayStart);
    expect(find.text(_l10n.rolePlayMatchGoal(70)), findsOneWidget);
    audio.sessions.first('A small yellow bird flew over', false);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(_l10n.rolePlayMatch(60)), findsOneWidget);
    expect(audio.playedCues, isEmpty);
    audio.sessions.first('A small yellow bird flew over my', false);
    await tester.pump();
    expect(find.text(_l10n.rolePlayMatch(70)), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 950));
    expect(audio.playedCues, isEmpty);
    audio.sessions.first(
      'A small green bird went under our house this morning',
      false,
    );
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(_l10n.rolePlayMatch(60)), findsOneWidget);
    expect(audio.playedCues, isEmpty);
    audio.sessions.first(
      'A small green bird went over our house this morning',
      false,
    );
    await tester.pump();
    expect(find.text(_l10n.rolePlayMatch(70)), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 950));
    expect(audio.playedCues.single.id, '1');
    expect(audio.activity.spoken, 10);
  });

  const answer =
      'I did, and 60 is far more than I was expecting.\n'
      "I imagined a few strings of fairy lights, not a whole evening's worth of things to look at.";
  const heardAnswer =
      'and sixty is far more than I was expecting I a few of fairy lights '
      'not a whole worth of things to';

  for (final isFinal in [false, true]) {
    testWidgets(
      'line 2 hands off once at 75% without "look at" (final $isFinal)',
      (tester) async {
        final audio = _DialogueAudio();
        await tester.pumpWidget(
          _app(
            _screen(
              audio,
              lines: const ['Hello.', answer, 'That was my assumption too.'],
            ),
          ),
        );
        await _tap(tester, _l10n.rolePlaySecondRole);
        await _tap(tester, _l10n.rolePlayStart);
        audio.lineEndings.single.complete();
        await tester.pumpAndSettle();
        final report = audio.sessions.single;
        report(heardAnswer, false);
        await tester.pump(const Duration(milliseconds: 800));
        expect(find.text(_l10n.rolePlayMatch(75)), findsOneWidget);
        expect(audio.playedCues, hasLength(1));
        report('$heardAnswer.', isFinal);
        await tester.pump(
          isFinal ? Duration.zero : const Duration(milliseconds: 1100),
        );
        expect(audio.playedCues.map((cue) => cue.id), ['0', '2']);
        report(heardAnswer, true);
        await tester.pump(const Duration(seconds: 3));
        expect(audio.playedCues, hasLength(2));
        expect(audio.activity.spoken, 22);
      },
    );
  }

  testWidgets('exactly 70% advances after a pause, 60% keeps listening', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    const line = 'A small yellow bird flew over my house this morning.';
    await tester.pumpWidget(_app(_screen(audio, lines: const [line, 'Yes.'])));
    await _tap(tester, _l10n.rolePlayStart);
    audio.sessions.single('A small yellow bird flew over', false);
    await tester.pump(const Duration(seconds: 3));
    expect(audio.playedCues, isEmpty);
    audio.sessions.single('A small yellow bird flew over my', false);
    await tester.pump(const Duration(seconds: 2));
    expect(audio.playedCues.single.id, '1');
    expect(audio.activity.spoken, 7);
  });

  const prefix = 'They found a whole suit of armour near the';
  const line = '$prefix old clay figures in China.';

  testWidgets(
    '78% advances after a pause and keeps listening while speech changes',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, lines: const [line, 'Yes.'])),
      );
      await _tap(tester, _l10n.rolePlayStart);
      final report = audio.sessions.single;
      report('$prefix old', false);
      await tester.pump(const Duration(milliseconds: 1400));
      report('$prefix old clay', false);
      await tester.pump(const Duration(milliseconds: 1400));
      expect(find.text(_l10n.rolePlayMatch(78)), findsOneWidget);
      expect(audio.playedCues, isEmpty);
      await tester.pump(const Duration(milliseconds: 500));
      expect(audio.playedCues.single.id, '1');
      expect(audio.activity.spoken, 11);
    },
  );

  testWidgets('pause cancels a pending handoff and resume restores it', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    await tester.pumpWidget(_app(_screen(audio, lines: const [line, 'Yes.'])));
    await _tap(tester, _l10n.rolePlayStart);
    audio.sessions.single('$prefix old clay', false);
    await tester.pump();
    await tester.tap(find.byTooltip(_l10n.rolePlayPause));
    await tester.pump(const Duration(seconds: 4));
    expect(audio.playedCues, isEmpty);
    await _tap(tester, _l10n.continueLabel);
    expect(find.text(_l10n.rolePlayMatch(78)), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(audio.playedCues.single.id, '1');
    expect(audio.activity.spoken, 11);
  });

  const hastings =
      'Have you seen the lakeside light display in Hastings has opened?';
  const scenes = 'Apparently there are 60 illuminated scenes';
  const walkway = 'along the walkway and it runs right through to';
  const display = '$hastings\n$scenes $walkway 9 January.';

  testWidgets(
    'slow reading keeps earlier highlights when iOS sends only the next phrase',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, lines: const [display, 'Yes.'])),
      );
      await _tap(tester, _l10n.rolePlayStart);
      final report = audio.sessions.single;
      report('$hastings $scenes', false);
      await tester.pump(const Duration(seconds: 3));
      expect(find.text(_l10n.rolePlayMatch(60)), findsOneWidget);
      report('along', false);
      await tester.pump();
      report('along the walkway', false);
      await tester.pump(const Duration(milliseconds: 1500));
      expect(find.text(_l10n.rolePlayMatch(71)), findsOneWidget);
      report('$walkway fine January', false);
      await tester.pump();
      // Ten exact words in the last phrase alone used to replace the first 17.
      expect(find.text(_l10n.rolePlayMatch(96)), findsOneWidget);
      final rich =
          tester.widget<Text>(find.text(display)).textSpan! as TextSpan;
      final highlighted = rich.children!
          .whereType<TextSpan>()
          .where((s) => s.style?.decoration == TextDecoration.underline)
          .map((s) => s.text);
      expect(highlighted, hasLength(27));
      expect(
        highlighted,
        containsAllInOrder(['Have', 'Hastings', 'scenes', 'along', 'January']),
      );
      expect(highlighted, isNot(contains('9')));
      expect(audio.playedCues, isEmpty);
      report('$walkway nine January', false);
      await tester.pump();
      expect(find.text(_l10n.rolePlayMatch(100)), findsOneWidget);
      report('$walkway nine January', true);
      await tester.pumpAndSettle();
      expect(audio.playedCues.single.id, '1');
      expect(audio.activity.spoken, 28);
    },
  );

  testWidgets(
    'overlapping and cumulative reports do not count speech twice across pauses',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, lines: const [display, 'Yes.'])),
      );
      await _tap(tester, _l10n.rolePlayStart);
      final report = audio.sessions.single;
      report(hastings, false);
      await tester.pump(const Duration(seconds: 2));
      report('has opened $scenes', false);
      await tester.pump();
      expect(find.text(_l10n.rolePlayMatch(60)), findsOneWidget);
      report('$hastings $scenes', false);
      report('illuminated scenes along the', true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(_l10n.rolePlayMatch(67)), findsOneWidget);
      expect(audio.activity.spoken, 19);
      expect(audio.playedCues, isEmpty);
      expect(audio.sessions, hasLength(2));
      audio.sessions.last(
        'walkway and it runs right through to 9 January',
        true,
      );
      await tester.pumpAndSettle();
      expect(audio.playedCues.single.id, '1');
      expect(audio.activity.spoken, 28);
    },
  );

  testWidgets('line 3 stays live through a long pause below 70%', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    await tester.pumpWidget(
      _app(
        _screen(
          audio,
          lines: const ['Hello.', 'Hi.', line, 'That is amazing.'],
        ),
      ),
    );
    await _tap(tester, _l10n.rolePlayStart);
    audio.sessions.single('Hello', true);
    await tester.pumpAndSettle();
    audio.lineEndings.single.complete();
    await tester.pumpAndSettle();
    final first = audio.sessions.last;
    first(prefix, false);
    await tester.pump(const Duration(seconds: 4));
    expect(find.text(_l10n.rolePlayMatch(64)), findsOneWidget);
    expect(find.text(_l10n.rolePlayProgress(3, 4)), findsOneWidget);
    expect(audio.playedCues, hasLength(1));
    first(prefix, true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(audio.sessions, hasLength(3));
    expect(find.text(_l10n.rolePlayMatch(64)), findsOneWidget);
    first(line, true);
    await tester.pump();
    expect(audio.playedCues, hasLength(1));
    audio.sessions.last('old clay figures in China', true);
    await tester.pumpAndSettle();
    expect(audio.playedCues.map((p) => p.id), ['1', '3']);
    expect(audio.activity.spoken, 15);
  });

  testWidgets(
    'restarts rewind the live score within and across speech sessions',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, lines: const [line, 'Yes.'])),
      );
      await _tap(tester, _l10n.rolePlayStart);
      audio.sessions.first('$prefix they found a whole', false);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(_l10n.rolePlayMatch(28)), findsOneWidget);
      audio.sessions.first('$prefix $prefix', true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      audio.sessions.last('They found', true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(_l10n.rolePlayMatch(14)), findsOneWidget);
      expect(audio.sessions, hasLength(3));
      expect(audio.playedCues, isEmpty);
      audio.sessions.last(
        'a whole suit of armor near the old clay figures in China',
        true,
      );
      await tester.pumpAndSettle();
      expect(audio.playedCues.single.id, '1');
    },
  );

  testWidgets('pause, silent end and retry retain an unfinished 64 percent', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    await tester.pumpWidget(_app(_screen(audio, lines: const [line, 'Yes.'])));
    await _tap(tester, _l10n.rolePlayStart);
    audio.sessions.first(prefix, false);
    await tester.pump();
    await tester.tap(find.byTooltip(_l10n.rolePlayPause));
    await tester.pumpAndSettle();
    await _tap(tester, _l10n.continueLabel);
    expect(find.text(_l10n.rolePlayMatch(64)), findsOneWidget);
    audio.ends.last(null);
    await tester.pumpAndSettle();
    expect(find.text(_l10n.rolePlayTryAgain), findsOneWidget);
    await _tap(tester, _l10n.rolePlayTryAgain);
    expect(find.text(_l10n.rolePlayMatch(64)), findsOneWidget);
    audio.sessions.last('old clay figures in China', true);
    await tester.pumpAndSettle();
    expect(audio.activity.spoken, 14);
    expect(audio.playedCues.single.id, '1');
  });

  testWidgets(
    'capture ending waits for revisions even if the partial looked complete',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, lines: const [line, 'Yes.'])),
      );
      await _tap(tester, _l10n.rolePlayStart);
      audio.sessions.single(line, false);
      await tester.pump(const Duration(milliseconds: 500));
      audio.capture.single(false);
      await tester.pump(const Duration(seconds: 1));
      expect(audio.playedCues, isEmpty);
      audio.sessions.single(line, false);
      await tester.pump(const Duration(seconds: 1));
      expect(audio.playedCues, isEmpty);
      audio.sessions.single(prefix, true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(audio.playedCues, isEmpty);
      expect(audio.sessions, hasLength(2));
    },
  );

  testWidgets(
    'a misheard opening can be followed by a pause and the rest of the line',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(_app(_screen(audio)));
      await _tap(tester, _l10n.rolePlayStart);
      audio.sessions.single('Peace', true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(audio.sessions, hasLength(2));
      audio.sessions.last('bring your umbrella', true);
      await tester.pumpAndSettle();
      expect(audio.playedCues.single.id, '1');
      expect(audio.activity.spoken, 4);
    },
  );

  testWidgets('mic pulses only while native capture is live', (tester) async {
    final audio = _DialogueAudio()..ready = false;
    await tester.pumpWidget(_app(_screen(audio), reduceMotion: false));
    await _tap(tester, _l10n.rolePlayStart);
    final pulse = find.byKey(const Key('role-play-mic-pulse'));
    expect(pulse, findsNothing);
    audio.capture.single(true);
    await tester.pump();
    expect(find.text(_l10n.rolePlayListening), findsOneWidget);
    final width = tester.getSize(pulse).width;
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.getSize(pulse).width, greaterThan(width));
    audio.capture.single(false);
    await tester.pump();
    expect(pulse, findsNothing);
    expect(find.text(_l10n.rolePlayListening), findsNothing);
    audio.sessions.single(_script.first, true);
    await tester.pumpAndSettle();
    expect(audio.playedCues.single.id, '1');
    expect(pulse, findsNothing);
  });

  testWidgets(
    'skip cancels delayed pass and rejects duplicate taps and late callbacks',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(_app(_screen(audio)));
      await _tap(tester, _l10n.rolePlayStart);
      audio.sessions.first(_script.first, false);
      final release = audio.pendingRelease = Completer<void>();
      await tester.tap(find.text(_l10n.rolePlaySkip));
      await tester.tap(find.text(_l10n.rolePlaySkip));
      audio.sessions.first(_script.first, true);
      audio.capture.first(true);
      await tester.pump(const Duration(seconds: 1));
      expect(audio.events, ['listen en-NZ', 'release microphone']);
      expect(find.byKey(const Key('role-play-live-mic')), findsNothing);
      release.complete();
      await tester.pumpAndSettle();
      expect(audio.playedCues.single.id, '1');
      expect(find.byIcon(Icons.check_circle_outline_rounded), findsNothing);
      // The card groups speaker, skipped status and line as one utterance.
      expect(
        tester.getSemantics(find.byKey(const ValueKey('role-row-0'))).label,
        contains(_l10n.rolePlaySkipped),
      );
      await _tap(tester, _l10n.rolePlaySkip);
      expect(audio.events.last, 'listen en-NZ');
      audio.lineEndings.first.complete();
      await tester.pumpAndSettle();
      expect(find.text(_l10n.rolePlayProgress(3, 4)), findsOneWidget);
      expect(audio.sessions, hasLength(2));
    },
  );

  testWidgets(
    'skip stays paused and can finish a final turn after speech fails',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, lines: _script.take(3).toList())),
      );
      await _tap(tester, _l10n.rolePlayStart);
      await tester.tap(find.byTooltip(_l10n.rolePlayPause));
      await tester.pumpAndSettle();
      await _tap(tester, _l10n.rolePlaySkip);
      expect(audio.playedCues, isEmpty);
      expect(find.text(_l10n.continueLabel), findsOneWidget);
      await _tap(tester, _l10n.rolePlaySkip);
      expect(audio.sessions, hasLength(1));
      await _tap(tester, _l10n.continueLabel);
      audio.ends.last('permission');
      await tester.pumpAndSettle();
      expect(find.text(_l10n.rolePlayTryAgain), findsOneWidget);
      await _tap(tester, _l10n.rolePlaySkip);
      expect(find.text(_l10n.rolePlayComplete), findsOneWidget);
      expect(find.text(_l10n.rolePlayCongratulations), findsNothing);
      expect(audio.activity.spoken, 0);
      expect(audio.activity.listened, 0);
    },
  );

  testWidgets(
    'pause and continue keep words already spoken without accepting late speech',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(_app(_screen(audio)));
      await _tap(tester, _l10n.rolePlayStart);
      audio.sessions.first('Please bring', false);
      await tester.pump();
      await tester.tap(find.byTooltip(_l10n.rolePlayPause));
      await tester.pumpAndSettle();
      audio.sessions.first(_script.first, true);
      await _tap(tester, _l10n.continueLabel);
      expect(find.text(_l10n.rolePlayMatch(50)), findsOneWidget);
      expect(audio.playedCues, isEmpty);
      audio.sessions.last('your umbrella', true);
      await tester.pumpAndSettle();
      expect(audio.playedCues.single.id, '1');
      expect(audio.activity.spoken, 4);
    },
  );

  testWidgets(
    'goal is held through pause, partner playback and saving, then released',
    (tester) async {
      final audio = _DialogueAudio();
      final history = _SavedSession();
      final saving = Completer<void>();
      history.draft.pending = saving;
      await tester.pumpWidget(
        _app(_screen(audio, history: history, lines: _script.take(2).toList())),
      );
      await tester.pumpAndSettle();
      expect(rolePlayInteractions.active, isFalse);
      await tester.ensureVisible(find.text(_l10n.rolePlayStart));
      await tester.pumpAndSettle();
      await _tap(tester, _l10n.rolePlayStart);
      expect(rolePlayInteractions.active, isTrue);
      await tester.tap(find.byTooltip(_l10n.rolePlayPause));
      await tester.pumpAndSettle();
      expect(rolePlayInteractions.active, isTrue);
      await _tap(tester, _l10n.continueLabel);
      audio.sessions.last(_script.first, true);
      await tester.pumpAndSettle();
      expect(audio.activity.spoken, 4);
      expect(rolePlayInteractions.active, isTrue);
      audio.lineEndings.single.complete();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text(_l10n.rolePlaySaving), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, _l10n.rolePlayFinish),
            )
            .onPressed,
        isNull,
      );
      expect(rolePlayInteractions.active, isTrue);
      saving.complete();
      await tester.pumpAndSettle();
      expect(rolePlayInteractions.active, isFalse);
      expect(find.text(_l10n.rolePlayReview), findsOneWidget);
    },
  );

  testWidgets('failed save can be retried without practising twice', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    final history = _SavedSession();
    history.draft.failOnce = true;
    await tester.pumpWidget(
      _app(_screen(audio, history: history, lines: _script.take(2).toList())),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(_l10n.rolePlayStart));
    await tester.pumpAndSettle();
    await _tap(tester, _l10n.rolePlayStart);
    audio.sessions.last(_script.first, true);
    await tester.pumpAndSettle();
    audio.lineEndings.single.complete();
    await tester.pumpAndSettle();
    expect(find.text(_l10n.rolePlaySaveError), findsOneWidget);
    await _tap(tester, _l10n.rolePlayTryAgain);
    expect(find.text(_l10n.rolePlayReview), findsOneWidget);
    expect(audio.sessions, hasLength(1));
    expect(audio.activity.spoken, 4);
  });

  testWidgets('leaving a session releases the goal deferral', (tester) async {
    final audio = _DialogueAudio();
    await tester.pumpWidget(_app(_screen(audio)));
    await _tap(tester, _l10n.rolePlayStart);
    expect(rolePlayInteractions.active, isTrue);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    expect(rolePlayInteractions.active, isFalse);
  });

  for (final enabled in [true, false]) {
    testWidgets(
      'completed practice saves and reopens history only when enabled ($enabled)',
      (tester) async {
        final audio = _DialogueAudio();
        final history = _SavedSession();
        Widget screen() => _app(
          _screen(audio, history: history, lines: _script.take(2).toList()),
        );
        await tester.pumpWidget(screen());
        await tester.pumpAndSettle();
        if (!enabled) await _tap(tester, _l10n.rolePlaySave);
        await tester.ensureVisible(find.text(_l10n.rolePlayStart));
        await tester.pumpAndSettle();
        await _tap(tester, _l10n.rolePlayStart);
        expect(audio.paths.single, enabled ? '/temporary/0.caf' : null);
        audio.sessions.single(_script.first, true);
        await tester.pumpAndSettle();
        expect(history.draft.result, isNull);
        audio.lineEndings.single.complete();
        await tester.pumpAndSettle();
        expect(
          find.text(_l10n.rolePlayReview),
          enabled ? findsOneWidget : findsNothing,
        );
        expect(history.draft.result != null, enabled);
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(screen());
        await tester.pumpAndSettle();
        expect(find.text(_l10n.rolePlayHistory), findsOneWidget);
        expect(
          find.text(_l10n.rolePlayEmptyHistory),
          enabled ? findsNothing : findsOneWidget,
        );
        expect(
          find.byIcon(Icons.play_circle_fill_rounded),
          enabled ? findsOneWidget : findsNothing,
        );
        expect(audio.sessions, hasLength(1));
      },
    );
  }

  for (final role in [0, 1]) {
    testWidgets('speaker $role keeps all five turns after voice grouping', (
      tester,
    ) async {
      final audio = _DialogueAudio();
      final pending = Completer<Set<int>?>();
      final lines = terracottaFragments.map((f) => f.$3).toList();
      final first = [0, 1, 3, 5, 7, 9, 11, 13, 15, 17];
      await tester.pumpWidget(
        _app(_screen(audio, lines: lines, detectTurns: (_) => pending.future)),
      );
      expect(find.text(_l10n.rolePlayStart), findsNothing);
      pending.complete({for (final i in first) i * 1500});
      await tester.pumpAndSettle();
      if (role == 1) await _tap(tester, _l10n.rolePlaySecondRole);
      await tester.ensureVisible(find.text(_l10n.rolePlayStart));
      await tester.pumpAndSettle();
      await _tap(tester, _l10n.rolePlayStart);
      for (final (turn, index) in first.indexed) {
        final end = turn + 1 < first.length ? first[turn + 1] : lines.length;
        expect(find.text(_l10n.rolePlayProgress(turn + 1, 10)), findsOneWidget);
        if (turn % 2 == role) {
          if (end - index > 1) {
            audio.sessions.last(lines[index], false);
            await tester.pump(const Duration(milliseconds: 1500));
            expect(
              find.text(_l10n.rolePlayProgress(turn + 1, 10)),
              findsOneWidget,
            );
          }
          audio.sessions.last(lines.sublist(index, end).join(' '), true);
        } else {
          expect(audio.playedCues.last, (
            id: '$index',
            nextCueStartMs: end == lines.length ? null : end * 1500,
          ));
          audio.lineEndings.last.complete();
        }
        await tester.pumpAndSettle();
      }
      expect(audio.sessions, hasLength(5));
      expect(audio.playedCues, hasLength(5));
      expect(find.text(_l10n.rolePlayCongratulations), findsOneWidget);
    });
  }

  testWidgets(
    'a timeout keeps the original cues without opening a turn editor',
    (tester) async {
      final audio = _DialogueAudio();
      final pending = Completer<Set<int>?>();
      await tester.pumpWidget(
        _app(_screen(audio, detectTurns: (_) => pending.future)),
      );
      await tester.pump(const Duration(seconds: 11));
      await tester.pumpAndSettle();
      expect(find.byType(ExpansionTile), findsNothing);
      expect(find.byType(CheckboxListTile), findsNothing);
      expect(find.text(_l10n.rolePlayFirstRole), findsOneWidget);
      expect(find.text(_l10n.rolePlaySecondRole), findsOneWidget);
      await _tap(tester, _l10n.rolePlayStart);
      pending.complete({0, 1500});
      await tester.pumpAndSettle();
      expect(find.text(_l10n.rolePlayProgress(1, 4)), findsOneWidget);
      audio.sessions.single(_script.first, true);
      await tester.pumpAndSettle();
      expect(audio.playedCues.single, (id: '1', nextCueStartMs: 3000));
    },
  );

  testWidgets(
    'detected turns set the audio range and speaker without manual controls',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(
        _app(_screen(audio, detectTurns: (_) async => {0, 3000, 4500})),
      );
      await tester.pumpAndSettle();
      expect(find.byType(ExpansionTile), findsNothing);
      expect(find.byType(CheckboxListTile), findsNothing);
      await _tap(tester, _l10n.rolePlaySecondRole);
      await tester.ensureVisible(find.text(_l10n.rolePlayStart));
      await tester.pumpAndSettle();
      await _tap(tester, _l10n.rolePlayStart);
      expect(audio.playedCues.single, (id: '0', nextCueStartMs: 3000));
      expect(find.text(_l10n.rolePlayProgress(1, 3)), findsOneWidget);
      audio.lineEndings.single.complete();
      await tester.pumpAndSettle();
      expect(find.text(_l10n.rolePlayProgress(2, 3)), findsOneWidget);
      expect(audio.sessions, hasLength(1));
    },
  );

  testWidgets(
    'shows the whole dialogue, marks exact words and waits during revisions',
    (tester) async {
      final audio = _DialogueAudio();
      const lines = [
        'Please bring your umbrella today.',
        'It might rain later.',
        'Fine.',
      ];
      await tester.pumpWidget(_app(_screen(audio, lines: lines)));
      await _tap(tester, _l10n.rolePlayStart);
      for (final line in lines) {
        expect(find.text(line), findsOneWidget);
      }
      audio.sessions.first('Please bring your umbrella', false);
      await tester.pump();
      expect(find.text(_l10n.rolePlayMatch(80)), findsOneWidget);
      final rich =
          tester.widget<Text>(find.text(lines.first)).textSpan! as TextSpan;
      expect(
        rich.children!
            .whereType<TextSpan>()
            .where((s) => s.style?.decoration == TextDecoration.underline)
            .map((s) => s.text),
        ['Please', 'bring', 'your', 'umbrella'],
      );
      await tester.pump(const Duration(milliseconds: 500));
      audio.sessions.first('Please bring', false);
      await tester.pump(const Duration(seconds: 1));
      expect(audio.playedCues, isEmpty);
      audio.sessions.first('Please bring your umbrella', false);
      await tester.pump(const Duration(milliseconds: 950));
      expect(audio.playedCues, isEmpty);
      audio.sessions.first('Please bring an umbrella today', false);
      await tester.pump(const Duration(milliseconds: 950));
      expect(audio.playedCues.single.id, '1');
    },
  );

  testWidgets(
    'continues after a mid-sentence pause, keeping previous matches',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(_app(_screen(audio)));
      await _tap(tester, _l10n.rolePlayStart);
      audio.sessions.first('Please bring', true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(audio.playedCues, isEmpty);
      expect(audio.sessions, hasLength(2));
      audio.sessions.last('your umbrella', true);
      await tester.pumpAndSettle();
      expect(audio.playedCues.single.id, '1');
    },
  );

  testWidgets(
    'partner highlight tracks real playback and pause discards stale events',
    (tester) async {
      final audio = _DialogueAudio();
      final pos = StreamController<Duration>.broadcast();
      addTearDown(pos.close);
      await tester.pumpWidget(_app(_screen(audio, positions: pos.stream)));
      await _tap(tester, _l10n.rolePlaySecondRole);
      await _tap(tester, _l10n.rolePlayStart);
      final before = _positions(tester, _script.first);
      for (final (ms, word) in [(150, 'Please'), (480, 'bring')]) {
        pos.add(Duration(milliseconds: ms));
        await tester.pumpAndSettle();
        _checkHighlightMetrics(tester, _script.first);
        expect(_positions(tester, _script.first), before);
        final span =
            tester.widget<Text>(find.text(_script.first)).textSpan! as TextSpan;
        expect(
          span.children!
              .whereType<TextSpan>()
              .singleWhere((s) => s.style?.backgroundColor != null)
              .text,
          word,
        );
      }
      await tester.tap(find.byTooltip(_l10n.rolePlayPause));
      await tester.pump();
      audio.lineEndings.first.complete();
      await tester.pumpAndSettle();
      expect(audio.sessions, isEmpty);
      await _tap(tester, _l10n.continueLabel);
      expect(audio.playedCues.map((p) => p.id), ['0', '0']);
    },
  );

  testWidgets(
    'first role shows a live match and waits for a passing final result',
    (tester) async {
      final audio = _DialogueAudio();
      await tester.pumpWidget(_app(_screen(audio)));
      await _tap(tester, _l10n.rolePlayStart);

      expect(audio.events, ['listen en-NZ']);
      expect(find.text(_l10n.rolePlayYourTurn), findsOneWidget);
      expect(find.text(_script[0]), findsOneWidget);

      audio.sessions.single('Please bring your', false);
      await tester.pump();
      expect(find.text(_l10n.rolePlayMatch(75)), findsOneWidget);
      expect(audio.events, ['listen en-NZ']);

      audio.sessions.single('bring', true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(audio.sessions, hasLength(2));
      audio.sessions.last('', true);
      await tester.pumpAndSettle();
      expect(find.text(_l10n.rolePlayMatch(25)), findsOneWidget);
      expect(
        find.text(_l10n.rolePlayProgress(1, _script.length)),
        findsOneWidget,
      );
      expect(audio.playedCues, isEmpty);
      await _tap(tester, _l10n.rolePlayTryAgain);

      // A result from the first attempt must never affect a later attempt.
      audio.sessions.first(_script[0], true);
      await tester.pump();
      expect(audio.playedCues, isEmpty);

      final release = audio.pendingRelease = Completer<void>();
      audio.sessions.last(_script[0], true);
      await tester.pump();
      expect(audio.events.last, 'release microphone');
      expect(audio.playedCues, isEmpty);
      release.complete();
      await tester.pumpAndSettle();

      expect(audio.playedCues.single, (id: '1', nextCueStartMs: 3000));
      expect(find.text(_l10n.rolePlayPartnerTurn), findsOneWidget);
      expect(find.text(_script[1]), findsOneWidget);
      audio.lineEndings.single.complete();
      await tester.pumpAndSettle();
      expect(audio.events.last, 'listen en-NZ');
      expect(find.text(_script[2]), findsOneWidget);
    },
  );

  testWidgets('second role starts with the partner and finishes in cue order', (
    tester,
  ) async {
    final audio = _DialogueAudio();
    await tester.pumpWidget(_app(_screen(audio)));
    await _tap(tester, _l10n.rolePlaySecondRole);
    await _tap(tester, _l10n.rolePlayStart);

    expect(audio.events, ['play 0']);
    expect(find.text(_l10n.rolePlayPartnerTurn), findsOneWidget);
    expect(find.text(_script[0]), findsOneWidget);
    audio.lineEndings.single.complete();
    await tester.pumpAndSettle();

    expect(audio.events, ['play 0', 'listen en-NZ']);
    audio.sessions.single(_script[1], true);
    await tester.pumpAndSettle();
    expect(audio.events.last, 'play 2');
    expect(audio.sessions, hasLength(1));
    audio.lineEndings.last.complete();
    await tester.pumpAndSettle();

    expect(find.text(_script[3]), findsOneWidget);
    audio.sessions.last(_script[3], true);
    await tester.pumpAndSettle();
    expect(audio.events, [
      'play 0',
      'listen en-NZ',
      'release microphone',
      'play 2',
      'listen en-NZ',
      'release microphone',
    ]);
    expect(find.text(_l10n.rolePlayComplete), findsOneWidget);
  });

  testWidgets('leaving a playing cue prevents the microphone from opening', (
    tester,
  ) async {
    final navigator = GlobalKey<NavigatorState>();
    final audio = _DialogueAudio();
    await tester.pumpWidget(
      _app(
        const Scaffold(body: Text('Practice player')),
        navigatorKey: navigator,
      ),
    );
    unawaited(
      navigator.currentState!.push<void>(
        MaterialPageRoute(builder: (_) => _screen(audio)),
      ),
    );
    await tester.pumpAndSettle();
    await _tap(tester, _l10n.rolePlaySecondRole);
    await _tap(tester, _l10n.rolePlayStart);
    expect(audio.events, ['play 0']);

    navigator.currentState!.pop();
    await tester.pump();
    audio.lineEndings.single.complete();
    await tester.pumpAndSettle();

    expect(audio.events, ['play 0', 'release microphone', 'stop playback']);
    expect(find.text('Practice player'), findsOneWidget);
  });
}
