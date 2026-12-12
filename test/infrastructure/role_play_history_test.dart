import 'dart:io';

import 'package:app/domain/models/models.dart';
import 'package:app/infrastructure/local_audio_storage.dart';
import 'package:app/infrastructure/pcm_wave.dart';
import 'package:app/infrastructure/role_play_history.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const codec = MethodChannel('bantera/local_audio_storage');
  late Directory root;
  late RolePlayHistory history;
  late File original;
  final cues = [
    for (var i = 0; i < 4; i++)
      Cue(
        id: '$i',
        startTimeMs: i * 100,
        endTimeMs: i * 100 + 100,
        originalText: 'Line $i',
        translatedText: '',
      ),
  ];
  setUp(() async {
    root = await Directory.systemTemp.createTemp('review-test-');
    original = File('${root.path}/source.wav');
    await original.writeAsBytes([
      ...pcmWaveHeader(12800, 16000),
      for (var i = 0; i < 4; i++) ...List.filled(3200, i + 1),
    ]);
    history = RolePlayHistory('learner', 'lesson', original.path, root: root);
    messenger.setMockMethodCallHandler(codec, (call) async {
      if (call.method == 'compress') return false;
      expect(call.method, 'decodeVoice');
      return File(call.arguments['input']).readAsBytes();
    });
  });
  tearDown(() async {
    messenger.setMockMethodCallHandler(codec, null);
    await root.delete(recursive: true);
  });

  for (final role in [0, 1]) {
    test(
      'role $role saves only the learner takes and original partner audio in order',
      () async {
        final draft = await history.begin();
        final first = File(draft.nextTake(role, continuing: false));
        await first.writeAsBytes(List.filled(6400, 99));
        await File(
          draft.nextTake(role, continuing: false),
        ).writeAsBytes(List.filled(3200, 9));
        await File(
          draft.nextTake(role, continuing: true),
        ).writeAsBytes(List.filled(1600, 8));
        await File(
          draft.nextTake(role + 2, continuing: false),
        ).writeAsBytes(List.filled(2400, 7));
        expect(await history.list(), isEmpty);
        final saved = await draft.save(cues, role, {});
        await original.delete();
        expect(await first.exists(), isFalse);
        final entry = (await history.list()).single;
        expect(entry.role, role);
        expect(entry.path, saved.path);
        expect(entry.cues.last.endTimeMs, 425);
        expect(entry.cues[role].endTimeMs - entry.cues[role].startTimeMs, 150);
        final data = await LocalAudioStorage.readVoicePcm(entry.path);
        expect(data, [
          for (var i = 0; i < 4; i++)
            if (i == role) ...[
              ...List.filled(3200, 9),
              ...List.filled(1600, 8),
            ] else if (i == role + 2)
              ...List.filled(2400, 7)
            else
              ...List.filled(3200, i + 1),
        ]);
        expect(
          await RolePlayHistory('other', 'lesson', '', root: root).list(),
          isEmpty,
        );
        expect(
          await RolePlayHistory('learner', 'other', '', root: root).list(),
          isEmpty,
        );
        await saved.delete();
        expect(await history.list(), isEmpty);
      },
    );
  }

  test('reopening during export waits for the committed recording', () async {
    final draft = await history.begin();
    await File(
      draft.nextTake(0, continuing: false),
    ).writeAsBytes(List.filled(3200, 9));
    final saving = draft.save(cues, 0, {2});
    final reopened = RolePlayHistory(
      'learner',
      'lesson',
      original.path,
      root: root,
    );
    final entries = await reopened.list();
    expect(entries.single.path, (await saving).path);
  });
  test(
    'the original recording remains available to retry after export failure',
    () async {
      final draft = await history.begin();
      final take = File(draft.nextTake(0, continuing: false));
      await take.writeAsBytes(List.filled(3200, 9));
      final moved = await original.rename('${root.path}/restored.wav');
      await expectLater(
        draft.save(cues, 0, {2}),
        throwsA(isA<FileSystemException>()),
      );
      expect(await take.exists(), isTrue);
      expect(await history.list(), isEmpty);
      await moved.rename(original.path);
      await draft.save(cues, 0, {2});
      expect(await take.exists(), isFalse);
      expect(await history.list(), hasLength(1));
    },
  );

  test('discard and missing audio leave no partial history', () async {
    final draft = await history.begin();
    final take = File(draft.nextTake(0, continuing: false));
    await take.writeAsBytes([1, 2]);
    await draft.discard();
    expect(await take.exists(), isFalse);
    final other = await history.begin();
    addTearDown(other.discard);
    await expectLater(other.save(cues, 0, {}), throwsFormatException);
    expect(await history.list(), isEmpty);
  });

  test(
    'skipped turns have zero length and account removal clears sessions',
    () async {
      for (var n = 0; n < 2; n++) {
        final draft = await history.begin();
        await File(
          draft.nextTake(0, continuing: false),
        ).writeAsBytes(List.filled(3200, 9));
        final saved = await draft.save(cues, 0, {1, 2});
        expect(saved.cues.map((c) => c.startTimeMs), [0, 100, 100, 100]);
        expect(saved.cues.last.endTimeMs, 200);
      }
      expect(await history.list(), hasLength(2));
      await RolePlayHistory.removeUser('learner', root: root);
      expect(await history.list(), isEmpty);
    },
  );
}
