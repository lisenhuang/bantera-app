import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';

import 'role_play_history.dart';

/// Text and both locales identify a translation even when a saved recording
/// has different timestamps, cue IDs or speaker boundaries. Account removal
/// clears this directory along with the associated Role-play history.
class RolePlayTranslationCache {
  RolePlayTranslationCache(this.owner, {this.root});
  final String owner;
  final Directory? root;

  Future<File> _file(String source, String target, String text) async {
    final dir = await RolePlayHistory.translationDirectory(owner, root: root);
    final key = sha256.convert(utf8.encode(jsonEncode([source, target, text])));
    return File('${dir.path}/$key.txt');
  }

  Future<String?> read(String source, String target, String text) async {
    try {
      final file = await _file(source, target, text);
      if (!await file.exists()) return null;
      final result = (await file.readAsString()).trim();
      return result.isEmpty ? null : result;
    } catch (_) {
      return null;
    }
  }

  Future<void> write(
    String source,
    String target,
    String text,
    String result,
  ) async {
    if (result.trim().isEmpty) return;
    try {
      final file = await _file(source, target, text);
      await file.parent.create(recursive: true);
      final temp = File('${file.path}.${const Uuid().v4()}.tmp');
      await temp.writeAsString(result, flush: true);
      await temp.rename(file.path);
    } catch (_) {
      // A storage failure must not interrupt the current lesson.
    }
  }
}
