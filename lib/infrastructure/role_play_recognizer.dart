import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

class RolePlayRecognitionException implements Exception {
  const RolePlayRecognitionException(this.code);

  final String code;
}

/// A single microphone turn using the platform's live speech recognizer.
class RolePlayRecognizer {
  factory RolePlayRecognizer() => _instance;

  RolePlayRecognizer._() {
    _channel.setMethodCallHandler(_onMessage);
  }

  static final _instance = RolePlayRecognizer._();
  static const _channel = MethodChannel('bantera/role_play_recognition');
  static const _maxTurn = Duration(seconds: 30);
  static const _iOSPause = Duration(seconds: 4);
  static const _finalResultTimeout = Duration(seconds: 3);

  int _nextAttempt = 0;
  int? _attempt;
  int? _nativeAttempt;
  Future<void>? _canceling;
  Timer? _turnTimer;
  Timer? _pauseTimer;
  void Function(String, bool)? _onResult;
  void Function(String?)? _onEnd;
  void Function(bool)? _onCapture;
  String? _lastTranscript;
  bool _finishing = false;

  Future<void> listen({
    required String locale,
    String? recordingPath,
    required void Function(String transcript, bool isFinal) onResult,
    required void Function(String? error) onEnd,
    required void Function(bool active) onCapture,
  }) async {
    final previous = cancel();
    final attempt = ++_nextAttempt;
    _attempt = attempt;

    try {
      await previous;
      if (_attempt != attempt) return;
      await _request(Permission.microphone);
      if (_attempt != attempt) return;
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        await _request(Permission.speech);
      }
      if (_attempt != attempt) return;

      _onResult = onResult;
      _onEnd = onEnd;
      _onCapture = onCapture;
      _nativeAttempt = attempt;
      await _channel.invokeMethod<void>('start', {
        'attempt': attempt,
        'locale': locale,
        'recordingPath': ?recordingPath,
      });
      if (_attempt != attempt || _finishing) return;
      // iOS acknowledges start after the audio engine is running. Android
      // signals readiness separately via RecognitionListener.
      if (defaultTargetPlatform == TargetPlatform.iOS) onCapture(true);
      _turnTimer = Timer(_maxTurn, () => unawaited(_finish(attempt)));
    } on PlatformException catch (error) {
      if (_attempt != attempt) return;
      _clearAttempt();
      throw RolePlayRecognitionException(error.code);
    } on MissingPluginException {
      if (_attempt != attempt) return;
      _clearAttempt();
      throw const RolePlayRecognitionException('unavailable');
    } on RolePlayRecognitionException {
      if (_attempt != attempt) return;
      _clearAttempt();
      rethrow;
    }
  }

  Future<void> cancel() {
    _nextAttempt++;
    final attempt = _nativeAttempt;
    _clearAttempt();
    if (attempt == null) return _canceling ?? Future.value();
    return _canceling = _cancelNative(attempt);
  }

  Future<void> _cancelNative(int attempt) async {
    try {
      await _channel.invokeMethod<void>('cancel', {'attempt': attempt});
    } on MissingPluginException {
      // A detached platform channel can no longer own an active turn.
    } finally {
      _canceling = null;
    }
  }

  static Future<void> _request(Permission permission) async {
    if (!(await permission.request()).isGranted) {
      throw const RolePlayRecognitionException('permission');
    }
  }

  Future<void> _onMessage(MethodCall message) async {
    final args = message.arguments as Map?;
    final attempt = args?['attempt'] as int?;
    if (attempt == null || attempt != _nativeAttempt) return;

    if (message.method == 'capture') {
      if (!_finishing) _onCapture?.call(args?['active'] == true);
    } else if (message.method == 'result') {
      final text = args?['transcript'] as String? ?? '';
      final isFinal = args?['isFinal'] == true;
      if (!isFinal &&
          !_finishing &&
          text.isNotEmpty &&
          text != _lastTranscript &&
          defaultTargetPlatform == TargetPlatform.iOS) {
        _pauseTimer?.cancel();
        _pauseTimer = Timer(_iOSPause, () => unawaited(_finish(attempt)));
      }
      _lastTranscript = text;
      _onResult?.call(text, isFinal);
    } else if (message.method == 'end') {
      final onEnd = _onEnd;
      _clearAttempt();
      onEnd?.call(args?['error'] as String?);
    }
  }

  Future<void> _finish(int attempt) async {
    if (_nativeAttempt != attempt || _finishing) return;
    _finishing = true;
    _onCapture?.call(false);
    _turnTimer?.cancel();
    _pauseTimer?.cancel();
    try {
      await _channel.invokeMethod<void>('finish', {'attempt': attempt});
    } catch (_) {
      await _endAfterTimeout(attempt, 'unavailable');
      return;
    }
    if (_nativeAttempt != attempt) return;
    _turnTimer = Timer(
      _finalResultTimeout,
      () => unawaited(_endAfterTimeout(attempt, null)),
    );
  }

  Future<void> _endAfterTimeout(int attempt, String? error) async {
    if (_nativeAttempt != attempt) return;
    final onEnd = _onEnd;
    final closing = cancel();
    final cancellation = _nextAttempt;
    try {
      await closing;
    } catch (_) {
      error = 'unavailable';
    }
    if (_nextAttempt == cancellation) onEnd?.call(error);
  }

  void _clearAttempt() {
    _attempt = null;
    _nativeAttempt = null;
    _turnTimer?.cancel();
    _pauseTimer?.cancel();
    _lastTranscript = null;
    _finishing = false;
    _onResult = null;
    _onEnd = null;
    _onCapture = null;
  }
}
