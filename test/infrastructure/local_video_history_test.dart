import 'dart:convert';
import 'dart:io';

import 'package:app/core/auth_session_notifier.dart';
import 'package:app/core/apple_system_version.dart';
import 'package:app/presentation/practice/local_video_translations.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/infrastructure/local_practice_database.dart';
import 'package:app/infrastructure/local_practice_repository.dart';
import 'package:app/infrastructure/video_processing_service.dart';
import 'package:characters/characters.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'reopen saved practice and delete its copy, cues and translations only',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'bantera-video-history-',
      );
      const channel = MethodChannel('plugins.flutter.io/path_provider');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (_) async => root.path);
      addTearDown(() async {
        messenger.setMockMethodCallHandler(channel, null);
        await root.delete(recursive: true);
      });
      expect((await getApplicationSupportDirectory()).path, root.path);
      await File('${root.path}/auth_session.json').writeAsString(
        jsonEncode({
          'provider': 'email',
          'accountLabel': 'local-video-test',
          'issuedAt': DateTime.now().toIso8601String(),
          'expiresIn': 3600,
          'accessToken': 'test',
        }),
      );
      await AuthSessionNotifier.instance.initialize();
      final repo = LocalPracticeRepository.instance;
      final db = LocalPracticeDatabase.instance;
      addTearDown(db.close);
      await repo.refreshForCurrentUser();
      expect(repo.errorMessage, isNull);
      final original = await File(
        '${root.path}/source.mov',
      ).writeAsBytes([1, 2, 3]);
      final id = repo.createDraftId();
      await repo.savePreparedSession(
        id: id,
        title: 'Test clip',
        prepared: PreparedVideoUpload(
          file: original,
          fileName: 'source.mov',
          transcriptText: 'Hello World Next Last',
          transcriptLanguage: 'English',
          transcriptLanguageCode: 'en',
          transcriptCues: const [
            VideoTranscriptCue(index: 0, startMs: 0, endMs: 900, text: 'Hello'),
            VideoTranscriptCue(
              index: 1,
              startMs: 900,
              endMs: 1900,
              text: 'World',
            ),
            VideoTranscriptCue(
              index: 2,
              startMs: 1900,
              endMs: 2900,
              text: 'Next',
            ),
            VideoTranscriptCue(
              index: 3,
              startMs: 2900,
              endMs: 3900,
              text: 'Last',
            ),
          ],
          durationMs: 4000,
          fileSizeBytes: 3,
          videoWidth: 240,
          videoHeight: 320,
          contentType: 'video/quicktime',
          shouldDeleteAfterUse: false,
        ),
        translatedCueTexts: const {},
        translatedLanguage: null,
      );
      await repo.refreshForCurrentUser();
      expect(repo.videos.single.title, 'Hello');
      final ready = await repo.openVideo(repo.videos.single.id);
      expect(ready.title, 'Hello');
      expect(ready.cues.every((cue) => cue.translatedText.isEmpty), isTrue);
      translationCapabilityForTesting = true;
      const bridge = MethodChannel('bantera/translation');
      addTearDown(() {
        messenger.setMockMethodCallHandler(bridge, null);
        translationCapabilityForTesting = null;
      });
      final calls = <String>[];
      int focus = 0;
      int outstanding = 0;
      messenger.setMockMethodCallHandler(bridge, (call) async {
        expect(call.method, 'translateTranscriptCues');
        final cue = ((call.arguments as Map)['cues'] as List).single as Map;
        expect(++outstanding, 1);
        calls.add(cue['text'] as String);
        if (calls.length == 1) focus = 3;
        await Future<void>.delayed(Duration.zero);
        outstanding--;
        return [
          {'id': cue['id'], 'translatedText': 'fr ${cue['text']}'},
        ];
      });
      LocalVideoTranslations queue({void Function()? onChanged}) =>
          LocalVideoTranslations(
            videoId: id,
            source: 'en',
            target: 'fr',
            cues: ready.cues,
            currentIndex: () => focus,
            onChanged: onChanged ?? () {},
            repository: repo,
          );
      late final LocalVideoTranslations first;
      first = queue(
        onChanged: () {
          if (first.texts.length == 2) first.stop();
        },
      );
      await Future.wait([first.run(), first.run()]);
      expect(calls, ['Hello', 'Last']);
      final partial = await repo.openVideo(id);
      expect(partial.cues.first.translatedText, 'fr Hello');
      expect(partial.cues.last.translatedText, 'fr Last');
      expect(partial.cues[1].translatedText, isEmpty);
      await queue().run();
      expect(calls, ['Hello', 'Last', 'World', 'Next']);
      await queue().run();
      expect(calls, hasLength(4));
      final reopened = await repo.openVideo(id);
      expect(reopened.cues[1].translatedText, 'fr World');
      final copy = File(reopened.localVideoPath);
      expect(copy.path, isNot(original.path));
      expect(await copy.exists(), isTrue);
      expect(
        await db.select(db.localPracticeTranslationEntries).get(),
        hasLength(4),
      );
      // History recomputes old entries from saved cues, not the stored filename.
      Future<void> editFirstCue(String text) async {
        await (db.update(db.localPracticeCueEntries)
              ..where((row) => row.cueIndex.equals(0)))
            .write(LocalPracticeCueEntriesCompanion(originalText: Value(text)));
        await repo.refreshForCurrentUser();
      }

      await editFirstCue('  A  short\n  introduction  ');
      expect(repo.videos.single.title, 'A short introduction');
      await editFirstCue(' \n\t ');
      expect(repo.videos.single.title, 'World');
      await editFirstCue(List.filled(44, '👩🏽‍💻').join());
      final short = repo.videos.single.title;
      expect(short.characters.length, 36);
      expect(short, '${List.filled(35, '👩🏽‍💻').join()}…');
      expect((await repo.fetchVideo(id))!.title, short);
      expect(
        (await db.select(db.localPracticeEntries).getSingle()).title,
        'Test clip',
      );
      await repo.deleteVideo(id);
      expect(repo.videos, isEmpty);
      expect(await repo.fetchVideo(id), isNull);
      expect(await db.select(db.localPracticeCueEntries).get(), isEmpty);
      expect(
        await db.select(db.localPracticeTranslationEntries).get(),
        isEmpty,
      );
      expect(await copy.exists(), isFalse);
      expect(await original.readAsBytes(), [1, 2, 3]);
    },
  );
}
