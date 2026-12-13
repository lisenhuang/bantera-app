import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../domain/models/models.dart';
import 'local_audio_storage.dart';
import 'pcm_wave.dart';

class RolePlayRecording {
  RolePlayRecording(
    this.folder,
    this.created,
    this.role,
    this.cues,
    this.skipped,
  );
  final Directory folder;
  final DateTime created;
  final int role;
  final List<Cue> cues;
  final Set<int> skipped;
  String get path => LocalAudioStorage.resolve('${folder.path}/review.wav');
  Future<void> delete() async => folder.delete(recursive: true);
}

/// Completed sessions are independent of the lesson cache and any subsequent
/// changes to the transcript, voice grouping or selected role.
class RolePlayHistory {
  RolePlayHistory(this.owner, this.lesson, this.source, {this.root});
  final String owner;
  final String lesson;
  final String source;
  final Directory? root;

  static String _key(String value) =>
      sha256.convert(utf8.encode(value)).toString();
  static Future<Directory> _account(String owner, Directory? root) async {
    final app = root ?? await getApplicationSupportDirectory();
    return Directory('${app.path}/role_play/${_key(owner)}');
  }

  static Future<Directory> translationDirectory(
    String owner, {
    Directory? root,
  }) async {
    final account = await _account(owner, root);
    return Directory('${account.path}/translations');
  }

  static Future<void> removeUser(String owner, {Directory? root}) async {
    final account = await _account(owner, root);
    if (await account.exists()) await account.delete(recursive: true);
  }

  Future<Directory> _folder() async {
    final account = await _account(owner, root);
    return Directory('${account.path}/${_key(lesson)}');
  }

  // Navigating back and reopening a lesson can race the AAC export.
  // Wait for the committed session directory, never read the staging area.
  static final _pending = <(String, String), Set<Completer<void>>>{};

  Future<List<RolePlayRecording>> list() async {
    final saving = _pending[(owner, lesson)];
    if (saving != null) await Future.wait(saving.map((s) => s.future));
    final folder = await _folder();
    final result = <RolePlayRecording>[];
    if (!await folder.exists()) return result;
    await for (final sub in folder.list(followLinks: false)) {
      if (sub is! Directory || sub.path.split('/').last.startsWith('.')) {
        continue;
      }
      try {
        final data =
            jsonDecode(await File('${sub.path}/session.json').readAsString())
                as Map;
        final record = RolePlayRecording(
          sub,
          DateTime.parse(data['created']).toLocal(),
          data['role'],
          [for (final c in data['cues']) Cue.fromJson(c)],
          Set<int>.from(data['skipped']),
        );
        if (record.cues.isNotEmpty && await File(record.path).exists()) {
          result.add(record);
        }
      } catch (_) {
        // A damaged entry should not hide the remaining history.
      }
    }
    result.sort((a, b) => b.created.compareTo(a.created));
    return result;
  }

  static final _cleaned = _clearStaleTakes();

  static Future<void> _clearStaleTakes() async {
    // Invoked before the first capture of this process. A previous process
    // may have been killed before the user could finish or exit.
    try {
      await for (final entity in Directory.systemTemp.list(
        followLinks: false,
      )) {
        if (entity is Directory &&
            entity.path.split('/').last.startsWith('bantera-role-')) {
          await entity.delete(recursive: true);
        }
      }
    } on FileSystemException {
      // iOS can reclaim temporary files while this directory is read.
    }
  }

  Future<RolePlayDraft> begin() async {
    await _cleaned;
    final folder = await _folder();
    await folder.create(recursive: true);
    if (Platform.isIOS && root == null) {
      await const MethodChannel(
        'bantera/local_audio_storage',
      ).invokeMethod<bool>('excludeFromBackup', {'input': folder.path});
    }
    return RolePlayDraft._(
      this,
      await Directory.systemTemp.createTemp('bantera-role-'),
    );
  }
}

class RolePlayDraft {
  RolePlayDraft._(this._history, this._temp);
  final RolePlayHistory _history;
  final Directory _temp;
  final _segments = <int, List<String>>{};
  int _number = 0;

  // One speech request can end mid-sentence. Keep all segments of that
  // reading, but a fresh retry starts over.
  String nextTake(int index, {required bool continuing}) {
    final path = '${_temp.path}/${_number++}.caf';
    if (!continuing) _segments.remove(index);
    (_segments[index] ??= []).add(path);
    return path;
  }

  Future<void> discard() async {
    try {
      if (await _temp.exists()) await _temp.delete(recursive: true);
    } on FileSystemException {
      // The system can purge the temporary directory independently.
    }
  }

  Future<RolePlayRecording> save(
    List<Cue> cues,
    int role,
    Set<int> skipped,
  ) async {
    final key = (_history.owner, _history.lesson);
    final finished = Completer<void>();
    final jobs = RolePlayHistory._pending.putIfAbsent(key, () => {});
    jobs.add(finished);
    try {
      final result = await _assemble(cues, role, skipped);
      await discard();
      return result;
    } finally {
      jobs.remove(finished);
      if (jobs.isEmpty) RolePlayHistory._pending.remove(key);
      finished.complete();
    }
  }

  // Keep the takes for another save attempt if the export fails. The screen
  // owns their cleanup when the learner leaves or starts another practice.
  Future<RolePlayRecording> _assemble(
    List<Cue> cues,
    int role,
    Set<int> skipped,
  ) async {
    final created = DateTime.now();
    final folder = await _history._folder();
    final id = const Uuid().v4();
    final pending = Directory('${folder.path}/.$id');
    try {
      await pending.create();
      final file = File('${pending.path}/review.wav');
      final output = await file.open(mode: FileMode.write);
      final timeline = <Cue>[];
      var bytes = 0;
      try {
        // A single continuous stream prevents a gap or an audio session
        // change at every speaker boundary. All sources are mono PCM16.
        final original = await LocalAudioStorage.readVoicePcm(_history.source);
        await output.writeFrom(Uint8List(44));
        for (final (i, cue) in cues.indexed) {
          final start = bytes ~/ 32;
          if (!skipped.contains(i)) {
            if (i % 2 == role) {
              for (final path in _segments[i] ?? const <String>[]) {
                final part = await LocalAudioStorage.readVoicePcm(path);
                await output.writeFrom(part);
                bytes += part.length;
              }
            } else {
              final from = cue.startTimeMs * 32;
              final until = i + 1 < cues.length
                  ? cue.endTimeMs.clamp(0, cues[i + 1].startTimeMs)
                  : cue.endTimeMs;
              final to = (until * 32).clamp(0, original.length);
              if (to > from) {
                await output.writeFrom(original, from, to);
                bytes += to - from;
              }
            }
            if (bytes ~/ 32 <= start) {
              throw const FormatException('Missing turn audio');
            }
          }
          timeline.add(
            Cue(
              id: cue.id,
              startTimeMs: start,
              endTimeMs: bytes ~/ 32,
              originalText: cue.originalText,
              translatedText: '',
            ),
          );
        }
        await output.setPosition(0);
        await output.writeFrom(pcmWaveHeader(bytes, 16000));
      } finally {
        await output.close();
      }
      await LocalAudioStorage.compress(file.path);
      await File('${pending.path}/session.json').writeAsString(
        jsonEncode({
          'created': created.toUtc().toIso8601String(),
          'role': role,
          'cues': timeline.map((c) => c.toJson()).toList(),
          'skipped': skipped.toList(),
        }),
        flush: true,
      );
      final saved = await pending.rename('${folder.path}/$id');
      return RolePlayRecording(saved, created, role, timeline, {...skipped});
    } finally {
      if (await pending.exists()) await pending.delete(recursive: true);
    }
  }
}
