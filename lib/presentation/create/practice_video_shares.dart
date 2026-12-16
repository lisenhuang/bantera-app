import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// One reader for cold launches and foreground returns. Leave the inbox alone
/// during calls, recording, onboarding or background-only engine starts.
class PracticeVideoShares {
  PracticeVideoShares({
    required this.interactions,
    required this.canPresent,
    required this.open,
    required this.onError,
  }) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'checkPending') check();
    });
  }

  static const _channel = MethodChannel('bantera/practice_video_shares');
  final Listenable interactions;
  final bool Function() canPresent;
  final Future<void> Function(String) open;
  final VoidCallback onError;

  bool _disposed = false;
  bool _checking = false;
  bool _checkAgain = false;
  bool _scheduled = false;
  bool _waiting = false;
  String? _pendingPath;
  Timer? _presentationRetry;

  void check() {
    if (_disposed || _scheduled) return;
    _presentationRetry?.cancel();
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      unawaited(_drain());
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _defer() {
    if (_waiting) return;
    _waiting = true;
    interactions.addListener(check);
  }

  void _stopWaiting() {
    if (!_waiting) return;
    _waiting = false;
    interactions.removeListener(check);
  }

  Future<void> _drain() async {
    if (_disposed) return;
    if (_checking) {
      // A share can arrive after the native read but before its reply.
      _checkAgain = true;
      return;
    }
    if (!canPresent()) {
      _defer();
      return;
    }
    _stopWaiting();
    _checking = true;
    try {
      _pendingPath ??= await _channel.invokeMethod<String>('takePending');
      final path = _pendingPath;
      if (_disposed || path == null) return;
      if (!canPresent()) {
        _defer();
        return;
      }
      _pendingPath = null;
      await open(path);
      // Another share can arrive while the first practice session is open.
      _checkAgain = true;
    } on PlatformException catch (error) {
      if (_disposed) return;
      if (error.code == 'share_busy') {
        // Dismissing a native sheet may not send a Flutter resume event.
        // Recheck call/recording state before trying to claim the share.
        _presentationRetry = Timer(const Duration(seconds: 1), check);
      } else {
        onError();
      }
    } on MissingPluginException {
      // An older host has no share extension.
    } finally {
      _checking = false;
      if (_checkAgain) {
        _checkAgain = false;
        check();
      }
    }
  }

  void dispose() {
    _disposed = true;
    _presentationRetry?.cancel();
    _channel.setMethodCallHandler(null);
    _stopWaiting();
  }
}
