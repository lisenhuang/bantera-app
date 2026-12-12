import 'dart:async';

import 'package:app/infrastructure/role_play_recognizer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = binding.defaultBinaryMessenger;
  const speechChannel = MethodChannel('bantera/role_play_recognition');
  const permissionChannel = MethodChannel(
    'flutter.baseflow.com/permissions/methods',
  );

  test(
    'repeated cancellation waits for the same native microphone release',
    () async {
      final recognizer = RolePlayRecognizer();
      final released = Completer<void>();
      final commands = <MethodCall>[];
      final transcripts = <String>[];
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      messenger.setMockMethodCallHandler(permissionChannel, (call) async {
        return {for (final permission in call.arguments as List) permission: 1};
      });
      messenger.setMockMethodCallHandler(speechChannel, (call) async {
        commands.add(call);
        if (call.method == 'cancel') await released.future;
        return null;
      });
      addTearDown(() async {
        if (!released.isCompleted) released.complete();
        await recognizer.cancel();
        messenger.setMockMethodCallHandler(speechChannel, null);
        messenger.setMockMethodCallHandler(permissionChannel, null);
        debugDefaultTargetPlatformOverride = null;
      });

      final capture = <bool>[];
      await recognizer.listen(
        onCapture: capture.add,
        locale: 'en-US',
        onResult: (text, _) => transcripts.add(text),
        onEnd: (_) => fail('Cancel should discard late native events.'),
      );
      final attempt = commands.single.arguments['attempt'];
      Future<void> reportCapture(bool active) async {
        await messenger.handlePlatformMessage(
          speechChannel.name,
          speechChannel.codec.encodeMethodCall(
            MethodCall('capture', {'attempt': attempt, 'active': active}),
          ),
          (_) {},
        );
      }

      expect(capture, isEmpty);
      await reportCapture(true);
      await reportCapture(false);
      expect(capture, [true, false]);
      final first = recognizer.cancel();
      await reportCapture(true);
      expect(capture, [true, false]);
      var secondFinished = false;
      final second = recognizer.cancel().then((_) => secondFinished = true);
      await messenger.handlePlatformMessage(
        speechChannel.name,
        speechChannel.codec.encodeMethodCall(
          MethodCall('result', {
            'attempt': attempt,
            'transcript': 'A late result',
            'isFinal': true,
          }),
        ),
        (_) {},
      );
      expect(commands.map((call) => call.method), ['start', 'cancel']);
      expect(transcripts, isEmpty);
      expect(secondFinished, isFalse);

      released.complete();
      await first;
      await second;
      expect(secondFinished, isTrue);
    },
  );
}
