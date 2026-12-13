import 'dart:async';
import 'dart:io';

import 'package:app/core/apple_system_version.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/infrastructure/role_play_history.dart';
import 'package:app/infrastructure/role_play_translation_cache.dart';
import 'package:app/infrastructure/translation_service.dart';
import 'package:app/presentation/practice/role_play_translation.dart';
import 'package:app/presentation/quick_practice/practice_translation_route.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory root;
  setUp(() {
    root = Directory.systemTemp.createTempSync('role-translation-');
    translationCapabilityForTesting = true;
  });
  tearDown(() async {
    translationCapabilityForTesting = null;
    await root.delete(recursive: true);
  });

  test(
    'start in the middle, wrap back and keep going after a failed cue',
    () async {
      const channel = MethodChannel('bantera/translation');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final calls = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        final input = ((call.arguments as Map)['cues'] as List).single;
        final text = input['text'] as String;
        calls.add(text);
        if (text == 'D') throw PlatformException(code: 'translation_failed');
        return [
          {'id': input['id'], 'translatedText': 'translated $text'},
        ];
      });
      final session = RolePlayTranslation(
        source: 'en',
        language: const TranslationLocaleOption(
          identifier: 'fr',
          displayName: 'French',
          isInstalled: true,
        ),
        cache: null,
      );
      addTearDown(session.dispose);
      final cues = [
        for (final text in ['A', 'B', 'C', 'D', 'C', 'E'])
          Cue(
            id: text,
            startTimeMs: 0,
            endTimeMs: 500,
            originalText: text,
            translatedText: '',
          ),
      ];
      final done = Completer<void>();
      session.addListener(() {
        if (session.translationFor('B') != null) done.complete();
      });
      session.focus(cues, 2);
      await done.future.timeout(const Duration(seconds: 5));
      expect(calls, ['C', 'D', 'E', 'A', 'B']);
      expect(session.translationFor('D'), isNull);
      expect(session.translationFor('E'), 'translated E');
      expect(session.translationFor('A'), 'translated A');
    },
  );

  test(
    'cache persists exact turns, isolates accounts and language pairs, and clears with the account',
    () async {
      final cache = RolePlayTranslationCache('one', root: root);
      await cache.write('en-NZ', 'fr', 'Hi.\nWelcome.', 'Bienvenue.');
      final reopened = RolePlayTranslationCache('one', root: root);
      expect(await reopened.read('en-NZ', 'fr', 'Hi.\nWelcome.'), 'Bienvenue.');
      expect(await reopened.read('en-NZ', 'fr', 'Hi.'), isNull);
      expect(await reopened.read('en-NZ', 'de', 'Hi.\nWelcome.'), isNull);
      expect(await reopened.read('en-US', 'fr', 'Hi.\nWelcome.'), isNull);
      expect(
        await RolePlayTranslationCache(
          'two',
          root: root,
        ).read('en-NZ', 'fr', 'Hi.\nWelcome.'),
        isNull,
      );
      await RolePlayHistory.removeUser('one', root: root);
      expect(await reopened.read('en-NZ', 'fr', 'Hi.\nWelcome.'), isNull);
    },
  );

  test(
    'reopening uses disk without native calls and translates only missing turns through the selected route',
    () async {
      final cache = RolePlayTranslationCache('one', root: root);
      await cache.write('ja', 'fr', 'saved', 'déjà enregistré');
      const english = TranslationLocaleOption(
        identifier: 'en',
        displayName: 'English',
        isInstalled: true,
      );
      const french = TranslationLocaleOption(
        identifier: 'fr',
        displayName: 'French',
        isInstalled: true,
      );
      final route = PracticeTranslationRoute(french, viaEnglish: english);
      final calls = <String>[];
      const channel = MethodChannel('bantera/translation');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      messenger.setMockMethodCallHandler(channel, (call) async {
        final args = call.arguments as Map;
        final input = (args['cues'] as List).single;
        final target = args['targetLocaleIdentifier'] as String;
        calls.add("${args['sourceLocaleIdentifier']}-$target:${input['text']}");
        return [
          {
            'id': input['id'],
            'translatedText': target == 'fr' ? 'nouveau' : 'new',
          },
        ];
      });
      final cues = [
        for (final text in ['saved', 'missing', 'later'])
          Cue(
            id: text,
            startTimeMs: 0,
            endTimeMs: 500,
            originalText: text,
            translatedText: '',
          ),
      ];
      Future<void> open() async {
        final session = RolePlayTranslation(
          source: 'ja',
          language: route,
          cache: RolePlayTranslationCache('one', root: root),
        );
        final ready = Completer<void>();
        session.addListener(() {
          if (session.translationFor('later') != null) ready.complete();
        });
        session.focus(cues, 0);
        await ready.future.timeout(const Duration(seconds: 5));
        expect(session.translationFor('saved'), 'déjà enregistré');
        expect(session.translationFor('missing'), 'nouveau');
        expect(session.translationFor('later'), 'nouveau');
        session.dispose();
      }

      await open();
      expect(calls, ['ja-en:missing', 'en-fr:new', 'ja-en:later', 'en-fr:new']);
      for (
        var i = 0;
        i < 100 &&
            (await cache.read('ja', 'fr', 'missing') == null ||
                await cache.read('ja', 'fr', 'later') == null);
        i++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(await cache.read('ja', 'fr', 'missing'), 'nouveau');
      expect(await cache.read('ja', 'fr', 'later'), 'nouveau');
      calls.clear();
      await open();
      expect(calls, isEmpty);
    },
  );
}
