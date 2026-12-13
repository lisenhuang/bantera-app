import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

/// Local fallback choices, separated by account and learning language.
class PracticeTranslationPreferences {
  PracticeTranslationPreferences({required this.file});
  static final instance = PracticeTranslationPreferences(
    file: () async => File(
      '${(await getApplicationSupportDirectory()).path}/practice_translation_languages.json',
    ),
  );
  final Future<File> Function() file;
  Future<void> _queue = Future.value();

  Future<T> _serial<T>(Future<T> Function() action) {
    final result = _queue.then((_) => action());
    _queue = result.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return result;
  }

  Future<Map<String, dynamic>> _read(File target) async {
    if (!await target.exists()) return {};
    try {
      return Map<String, dynamic>.from(
        jsonDecode(await target.readAsString()) as Map,
      );
    } on FormatException {
      return {};
    }
  }

  Future<String?> load(String owner, String language) => _serial(() async {
    final data = await _read(await file());
    return data[jsonEncode([owner, language])] as String?;
  });

  Future<String?> loadOverride(String owner, String language) =>
      load(owner, 'selected:$language');

  Future<void> saveOverride(String owner, String language, String target) =>
      save(owner, 'selected:$language', target);

  /// Keep the picker preference when the learner hides subtitles. Store the
  /// visibility and language together so an app restart cannot split the pair.
  Future<String?> visibleTarget(String owner, String language) =>
      load(owner, 'visible:$language');

  Future<void> save(String owner, String language, String target) =>
      _save(owner, language, target);

  Future<void> saveWithVisibility(
    String owner,
    String language,
    String target, {
    required bool visible,
  }) => _save(owner, language, target, visible: visible);

  Future<void> _save(
    String owner,
    String language,
    String target, {
    bool? visible,
  }) => _serial(() async {
    final destination = await file();
    final data = await _read(destination);
    data[jsonEncode([owner, language])] = target;
    if (visible != null) {
      final key = jsonEncode([owner, 'visible:$language']);
      if (visible) {
        data[key] = target;
      } else {
        data.remove(key);
      }
    }
    await destination.parent.create(recursive: true);
    final temporary = File('${destination.path}.tmp');
    await temporary.writeAsString(jsonEncode(data), flush: true);
    await temporary.rename(destination.path);
  });
}
