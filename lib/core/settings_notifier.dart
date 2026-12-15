import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import '../domain/audio_level.dart';
import 'app_locale.dart';
import 'ios_dev_version_bridge.dart';

class SettingsNotifier extends ChangeNotifier {
  SettingsNotifier._() : _settingsFileOverride = null;

  @visibleForTesting
  SettingsNotifier.forTesting({required File settingsFile})
    : _settingsFileOverride = settingsFile;

  final File? _settingsFileOverride;

  ThemeMode _themeMode = ThemeMode.system;
  bool _notificationsEnabled = true;
  bool _showTranslationWithTranscript = false;
  String? _lastTranscriptionLocale;
  AppLocalePreference _appLocalePreference = AppLocalePreference.system;
  bool _isInitialized = false;
  final Map<String, bool> _hideSameNativeSpeakers = {};

  bool hideSameNativeSpeakers(String? owner) =>
      owner != null && (_hideSameNativeSpeakers[owner] ?? false);

  Future<void> setHideSameNativeSpeakers(String owner, bool value) async {
    if (owner.isEmpty) return;
    await initialize();
    _hideSameNativeSpeakers[owner] = value;
    notifyListeners();
    await _persist();
  }

  AudioLevel? _audioLevel;
  AudioLevel? get audioLevel => _audioLevel;
  Future<void> _pendingWrite = Future.value();
  int? _devMockIosMajorVersion;
  bool _devShowAllLearningLanguages = false;

  ThemeMode get themeMode => _themeMode;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get showTranslationWithTranscript => _showTranslationWithTranscript;
  String? get lastTranscriptionLocale => _lastTranscriptionLocale;
  AppLocalePreference get appLocalePreference => _appLocalePreference;
  bool get isInitialized => _isInitialized;

  /// Dev-only: when non-null, overrides the iOS major version used for all feature checks.
  int? get devMockIosMajorVersion => _devMockIosMajorVersion;

  /// Dev-only, in-memory toggle for showing native transcription locales in
  /// learning-language pickers. This intentionally resets on every app launch.
  bool get devShowAllLearningLanguages => _devShowAllLearningLanguages;

  Future<void> initialize() async {
    if (_isInitialized) {
      return;
    }

    try {
      final file = await _settingsFile;
      if (await file.exists()) {
        final raw = await file.readAsString();
        if (raw.isNotEmpty) {
          final decoded = jsonDecode(raw);
          if (decoded is Map<String, dynamic>) {
            final discovery = decoded['hideSameNativeSpeakers'];
            if (discovery is Map) {
              for (final entry in discovery.entries) {
                if (entry.key is String && entry.value is bool) {
                  _hideSameNativeSpeakers[entry.key as String] =
                      entry.value as bool;
                }
              }
            }
            _audioLevel = AudioLevel.fromStorage(
              decoded['audioLevel'] as String?,
            );
            _themeMode = _themeModeFromString(decoded['themeMode']?.toString());
            _notificationsEnabled =
                decoded['notificationsEnabled'] as bool? ?? true;
            _showTranslationWithTranscript =
                decoded['showTranslationWithTranscript'] == true;
            final savedLocale = decoded['lastTranscriptionLocale']
                ?.toString()
                .trim();
            _lastTranscriptionLocale =
                savedLocale == null || savedLocale.isEmpty ? null : savedLocale;
            _appLocalePreference = AppLocalePreference.fromStorage(
              decoded['appLocale']?.toString(),
            );
            _devMockIosMajorVersion = _coerceDevMockIosMajorVersion(
              decoded['devMockIosMajorVersion'],
            );
          }
        }
      }
    } catch (_) {
      _audioLevel = null;
      _themeMode = ThemeMode.system;
      _notificationsEnabled = true;
      _showTranslationWithTranscript = false;
      _lastTranscriptionLocale = null;
      _appLocalePreference = AppLocalePreference.system;
      _devMockIosMajorVersion = null;
    } finally {
      _isInitialized = true;
    }
    await _syncDevMockIosToNativeAsync();
  }

  /// Only `null`, `17`, and `18` are valid; older persisted values (e.g. 15, 26) clear the mock.
  static int? _coerceDevMockIosMajorVersion(dynamic raw) {
    if (raw is! int) return null;
    if (raw == 17 || raw == 18) return raw;
    return null;
  }

  Future<void> _syncDevMockIosToNativeAsync() async {
    if (!Platform.isIOS) return;
    await IosDevVersionBridge.syncDevMockIosMajorVersionToNative(
      _devMockIosMajorVersion,
    );
  }

  void _syncDevMockIosToNative() {
    unawaited(_syncDevMockIosToNativeAsync());
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
      _persist();
    }
  }

  void toggleNotifications(bool value) {
    if (_notificationsEnabled != value) {
      _notificationsEnabled = value;
      notifyListeners();
      _persist();
    }
  }

  Future<void> setShowTranslationWithTranscript(bool value) async {
    if (_showTranslationWithTranscript == value) return;
    _showTranslationWithTranscript = value;
    notifyListeners();
    await _persist();
  }

  void setAppLocalePreference(AppLocalePreference value) {
    if (_appLocalePreference == value) {
      return;
    }
    _appLocalePreference = value;
    notifyListeners();
    _persist();
  }

  /// Call when the device locale changes and [appLocalePreference] is [system].
  void notifyLocaleChanged() {
    notifyListeners();
  }

  void setDevMockIosMajorVersion(int? value) {
    final next = value == null || value == 17 || value == 18 ? value : null;
    if (_devMockIosMajorVersion == next) return;
    _devMockIosMajorVersion = next;
    notifyListeners();
    _persist();
    _syncDevMockIosToNative();
  }

  void setDevShowAllLearningLanguages(bool value) {
    if (_devShowAllLearningLanguages == value) return;
    _devShowAllLearningLanguages = value;
    notifyListeners();
  }

  void setLastTranscriptionLocale(String? identifier) {
    final normalized = identifier?.trim();
    final nextValue = normalized == null || normalized.isEmpty
        ? null
        : normalized;

    if (_lastTranscriptionLocale == nextValue) {
      return;
    }

    _lastTranscriptionLocale = nextValue;
    notifyListeners();
    _persist();
  }

  Future<void> setAudioLevel(AudioLevel? level) async {
    if (_audioLevel == level) return;
    _audioLevel = level;
    notifyListeners();
    await _persist();
  }

  static final SettingsNotifier instance = SettingsNotifier._();

  Future<void> _persist() {
    // Serialize writes so quick changes cannot restore an older preference.
    return _pendingWrite = _pendingWrite.then((_) => _writeSettings());
  }

  Future<void> _writeSettings() async {
    try {
      final file = await _settingsFile;
      await file.parent.create(recursive: true);
      await file.writeAsString(
        jsonEncode(<String, dynamic>{
          'audioLevel': _audioLevel?.name,
          'hideSameNativeSpeakers': _hideSameNativeSpeakers,
          'themeMode': _themeMode.name,
          'notificationsEnabled': _notificationsEnabled,
          'showTranslationWithTranscript': _showTranslationWithTranscript,
          'lastTranscriptionLocale': _lastTranscriptionLocale,
          'appLocale': _appLocalePreference.storageValue,
          'devMockIosMajorVersion': _devMockIosMajorVersion,
        }),
      );
    } catch (_) {
      // Ignore local persistence failures and keep the in-memory setting.
    }
  }

  Future<File> get _settingsFile async {
    if (_settingsFileOverride != null) return _settingsFileOverride;
    final directory = await getApplicationSupportDirectory();
    return File('${directory.path}/settings.json');
  }

  static ThemeMode _themeModeFromString(String? value) {
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => ThemeMode.system,
    };
  }
}
