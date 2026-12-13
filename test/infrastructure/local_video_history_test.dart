import 'dart:convert';
import 'dart:io';

import 'package:app/core/auth_session_notifier.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/infrastructure/local_practice_database.dart';
import 'package:app/infrastructure/local_practice_repository.dart';
import 'package:app/infrastructure/video_processing_service.dart';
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
          transcriptText: 'Hello',
          transcriptLanguage: 'English',
          transcriptLanguageCode: 'en',
          transcriptCues: const [
            VideoTranscriptCue(index: 0, startMs: 0, endMs: 900, text: 'Hello'),
          ],
          durationMs: 1000,
          fileSizeBytes: 3,
          videoWidth: 240,
          videoHeight: 320,
          contentType: 'video/quicktime',
          shouldDeleteAfterUse: false,
        ),
        translatedCueTexts: {'$id-cue-0': 'Bonjour'},
        translatedLanguage: 'fr',
      );
      await repo.refreshForCurrentUser();
      final reopened = await repo.openVideo(repo.videos.single.id);
      expect(reopened.cues.single.translatedText, 'Bonjour');
      final copy = File(reopened.localVideoPath);
      expect(copy.path, isNot(original.path));
      expect(await copy.exists(), isTrue);
      expect(
        await db.select(db.localPracticeTranslationEntries).get(),
        hasLength(1),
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
