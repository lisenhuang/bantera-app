import 'dart:async';

import 'package:app/presentation/create/practice_video_shares.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const channel = MethodChannel('bantera/practice_video_shares');

  testWidgets('a native sheet delays a pending share until it can be shown', (
    tester,
  ) async {
    final available = ValueNotifier(true);
    final opened = <String>[];
    var reads = 0;
    var errors = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      _,
    ) async {
      reads++;
      if (reads == 1) throw PlatformException(code: 'share_busy');
      return reads == 2 ? '/tmp/queued.mp4' : null;
    });
    final shares = PracticeVideoShares(
      interactions: available,
      canPresent: () => available.value,
      open: (path) async => opened.add(path),
      onError: () => errors++,
    )..check();
    addTearDown(shares.dispose);
    await tester.pump();
    expect(errors, 0);
    // A call starting during the delay must prevent even a native claim.
    available.value = false;
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(reads, 1);
    available.value = true;
    await tester.pumpAndSettle();
    expect(opened, ['/tmp/queued.mp4']);
    expect(reads, 3);
    expect(errors, 0);
  });

  testWidgets('a foreground handoff wakes the inbox without a resume', (
    tester,
  ) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    final ready = Completer<String?>();
    final opened = <String>[];
    var reads = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'takePending');
      return ++reads == 1 ? ready.future : null;
    });
    final shares = PracticeVideoShares(
      interactions: ValueNotifier(true),
      canPresent: () => true,
      open: (path) async => opened.add(path),
      onError: () => fail('Unexpected import error'),
    );

    Future<void> wake() async {
      await messenger.handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('checkPending'),
        ),
        (_) {},
      );
      await tester.pump();
    }

    await wake();
    await wake();
    expect(reads, 1);
    expect(opened, isEmpty);
    ready.complete('/tmp/Instagram-clip.mp4');
    await tester.pumpAndSettle();
    expect(opened, ['/tmp/Instagram-clip.mp4']);
    expect(reads, 2);
    shares.dispose();
    await wake();
    expect(reads, 2);
  });

  testWidgets('resume during an empty read checks once more for a new share', (
    tester,
  ) async {
    final firstRead = Completer<String?>();
    var reads = 0;
    final opened = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      _,
    ) async {
      reads++;
      if (reads == 1) return firstRead.future;
      return reads == 2 ? '/tmp/new.mov' : null;
    });
    final shares = PracticeVideoShares(
      interactions: ValueNotifier(true),
      canPresent: () => true,
      open: (path) async => opened.add(path),
      onError: () => fail('Unexpected import error'),
    )..check();
    addTearDown(shares.dispose);
    await tester.pump();
    shares.check();
    await tester.pump();
    firstRead.complete(null);
    await tester.pumpAndSettle();
    expect(opened, ['/tmp/new.mov']);
    expect(reads, 3);
  });

  testWidgets('defers while busy and opens one practice screen at a time', (
    tester,
  ) async {
    final available = ValueNotifier(false);
    final pending = ['/tmp/one.mov', '/tmp/two.mp4'];
    final opened = <String>[];
    final first = Completer<void>();
    var reads = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      expect(call.method, 'takePending');
      reads++;
      return pending.isEmpty ? null : pending.removeAt(0);
    });
    final shares = PracticeVideoShares(
      interactions: available,
      canPresent: () => available.value,
      open: (path) async {
        opened.add(path);
        if (opened.length == 1) await first.future;
      },
      onError: () => fail('Unexpected import error'),
    );
    addTearDown(shares.dispose);

    shares.check();
    await tester.pump();
    expect(reads, 0);
    available.value = true;
    shares.check();
    await tester.pumpAndSettle();
    expect(opened, ['/tmp/one.mov']);
    shares.check();
    await tester.pumpAndSettle();
    expect(reads, 1);
    first.complete();
    await tester.pumpAndSettle();
    expect(opened, ['/tmp/one.mov', '/tmp/two.mp4']);
    expect(reads, 3);
  });

  testWidgets(
    'a call starting during handoff defers the claimed file without rereading it',
    (tester) async {
      final available = ValueNotifier(true);
      final claim = Completer<String?>();
      var reads = 0;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
        _,
      ) async {
        return ++reads == 1 ? claim.future : null;
      });
      final opened = <String>[];
      final shares = PracticeVideoShares(
        interactions: available,
        canPresent: () => available.value,
        open: (path) async => opened.add(path),
        onError: () => fail('Unexpected import error'),
      )..check();
      await tester.pump();
      available.value = false;
      claim.complete('/tmp/video.mp4');
      await tester.pump();
      expect(opened, isEmpty);
      available.value = true;
      await tester.pumpAndSettle();
      expect(opened, ['/tmp/video.mp4']);
      expect(reads, 2);
      shares.dispose();
      shares.check();
      await tester.pump();
      expect(reads, 2);
    },
  );

  testWidgets('failure to open a share is recoverable on resume', (
    tester,
  ) async {
    var errors = 0;
    var reads = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      _,
    ) async {
      if (++reads == 1) throw PlatformException(code: 'share_unavailable');
      return null;
    });
    final shares = PracticeVideoShares(
      interactions: ValueNotifier(true),
      canPresent: () => true,
      open: (_) async => fail('Empty inbox should not open practice'),
      onError: () => errors++,
    )..check();
    addTearDown(shares.dispose);
    await tester.pumpAndSettle();
    shares.check();
    await tester.pumpAndSettle();
    expect(errors, 1);
    expect(reads, 2);
  });
}
