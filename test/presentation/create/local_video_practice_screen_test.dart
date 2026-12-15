import 'dart:convert';
import 'dart:io';

import 'package:app/presentation/create/local_video_progress.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/infrastructure/local_practice_repository.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:app/presentation/create/local_video_practice_screen.dart';
import 'package:app/presentation/create/practice_video_cover.dart';
import 'package:app/presentation/practice/practice_player_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

LocalPracticeVideo saved(String title) => LocalPracticeVideo(
  id: 'local-practice-$title',
  title: title,
  transcriptPreview: 'Hello',
  spokenLanguage: 'EN',
  accent: 'English',
  durationMs: 65000,
  cueCount: 1,
  fileSizeBytes: 8192,
  localVideoPath: '/saved/$title.mov',
  translatedLanguage: 'fr',
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
  lastOpenedAt: null,
  description: '',
  transcriptionSource: 'On device',
  cues: [
    Cue(
      id: 'cue',
      startTimeMs: 0,
      endTimeMs: 1000,
      originalText: 'Hello',
      translatedText: 'Bonjour',
    ),
  ],
);

class _History extends ChangeNotifier implements LocalPracticeRepository {
  @override
  final List<LocalPracticeVideo> videos = [
    saved('Recent'),
    saved('Older'),
    saved('First'),
  ];
  final deleted = <String>[];
  final opened = <String>[];
  bool missing = false;
  int loads = 0;
  @override
  bool get isLoading => false;
  @override
  String? errorMessage;

  @override
  Future<void> refreshForCurrentUser({bool showLoadingState = true}) async {
    loads++;
    notifyListeners();
  }

  @override
  Future<LocalPracticeVideo> openVideo(String id) async {
    opened.add(id);
    if (missing) throw const LocalPracticeRepositoryException('Missing video');
    return videos.singleWhere((v) => v.id == id);
  }

  @override
  Future<void> deleteVideo(String id) async {
    deleted.add(id);
    videos.removeWhere((v) => v.id == id);
    notifyListeners();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Routes extends NavigatorObserver {
  late MaterialPageRoute<dynamic> last;
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route is MaterialPageRoute) last = route;
  }
}

void main() {
  testWidgets(
    'per-step ETA uses measured throughput and clears on saving and retry',
    (tester) async {
      final progress = LocalVideoProgress();
      Future<void> render() => tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(body: LocalVideoProgressBar(progress: progress)),
        ),
      );
      await render();
      expect(find.textContaining('Extracting audio'), findsOneWidget);
      progress.update('audio', 1200, 2608, const Duration(seconds: 8));
      progress.update('speech', 0, 2608, const Duration(seconds: 9));
      progress.update('speech', 652, 2608, const Duration(seconds: 20));
      expect(progress.remaining, isNull);
      progress.update('speech', 1304, 2608, const Duration(seconds: 30));
      progress.update('speech', 1000, 2608, const Duration(seconds: 32));
      progress.update('audio', 2608, 2608, const Duration(seconds: 34));
      await render();
      expect(find.text('50%'), findsOneWidget);
      expect(find.textContaining('00:20'), findsOneWidget);
      expect(
        tester
            .widget<LinearProgressIndicator>(
              find.byType(LinearProgressIndicator),
            )
            .value,
        .5,
      );
      progress.saving();
      await render();
      expect(find.textContaining('Saving this video'), findsOneWidget);
      expect(progress.remaining, isNull);
      progress.reset();
      expect(progress.fraction, isNull);
    },
  );

  late _History repo;
  late _Routes routes;

  Future<void> revealDelete(WidgetTester tester, String title) async {
    await tester.drag(
      find.byKey(ValueKey('local-practice-$title')),
      const Offset(-280, 0),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.delete_outline_rounded), findsOneWidget);
    expect(repo.deleted, isEmpty);
  }

  Future<void> mount(WidgetTester tester, {String? sharedVideoPath}) async {
    repo = _History();
    routes = _Routes();
    await tester.pumpWidget(
      MaterialApp(
        navigatorObservers: [routes],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: LocalVideoPracticeScreen(
          repository: repo,
          sharedVideoPath: sharedVideoPath,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(repo.loads, 1);
    expect(find.text('Practice History'), findsOneWidget);
  }

  testWidgets('a shared clip is preselected without opening Photos', (
    tester,
  ) async {
    final folder = Directory.systemTemp.createTempSync('practice-share-');
    addTearDown(() => folder.deleteSync(recursive: true));
    final video = File('${folder.path}/Instagram-test.mp4')
      ..writeAsBytesSync([1]);
    await mount(tester, sharedVideoPath: video.path);
    expect(find.text('Instagram-test.mp4'), findsOneWidget);
    expect(find.text('Choose a Different Video'), findsOneWidget);
    expect(find.text('Choose from Photos'), findsNothing);
    expect(repo.opened, isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
    'shows recent videos and expands to older videos. Only confirmed item is deleted',
    (tester) async {
      await mount(tester);
      expect(find.text('Recent'), findsOneWidget);
      expect(find.text('First'), findsNothing);
      await tester.tap(find.byIcon(Icons.expand_more));
      await tester.pumpAndSettle();
      expect(find.text('First'), findsOneWidget);
      expect(find.byIcon(Icons.delete_outline_rounded), findsNothing);

      final delete = find.descendant(
        of: find.byKey(const ValueKey('local-practice-Older')),
        matching: find.byIcon(Icons.delete_outline_rounded),
      );
      await revealDelete(tester, 'Recent');
      await revealDelete(tester, 'Older');
      expect(delete, findsOneWidget);
      await tester.tap(delete);
      await tester.pumpAndSettle();
      expect(find.textContaining('"Older"'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.deleted, isEmpty);
      expect(delete, findsNothing);
      await revealDelete(tester, 'Older');
      await tester.tap(delete);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(repo.deleted, ['local-practice-Older']);
      expect(repo.opened, isEmpty);
      expect(find.text('Older'), findsNothing);
      expect(find.text('First'), findsOneWidget);
      expect(find.text('Recent'), findsOneWidget);
      expect(find.byIcon(Icons.video_library_outlined), findsOneWidget);
    },
  );

  testWidgets(
    'history uses file covers and swiping back never opens or deletes',
    (tester) async {
      final paths = <String>[];
      const channel = MethodChannel('bantera/video_processing');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method != 'practiceVideoCover') return null;
        paths.add(call.arguments as String);
        return base64Decode(
          'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=',
        );
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      await mount(tester);
      expect(paths, ['/saved/Recent.mov', '/saved/Older.mov']);
      expect(
        find.descendant(
          of: find.byType(PracticeVideoCover),
          matching: find.byType(Image),
        ),
        findsNWidgets(2),
      );
      expect(find.byIcon(Icons.play_circle_outline), findsNothing);
      expect(find.byIcon(Icons.delete_outline_rounded), findsNothing);
      await revealDelete(tester, 'Recent');
      await tester.dragFrom(
        tester.getCenter(find.byKey(const ValueKey('local-practice-Recent'))),
        const Offset(125, 0),
      );
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.delete_outline_rounded), findsNothing);
      expect(repo.opened, isEmpty);
      expect(repo.deleted, isEmpty);
    },
  );

  testWidgets(
    'opens the existing local player with saved cues and translations',
    (tester) async {
      await mount(tester);
      final setup = tester.element(find.byType(LocalVideoPracticeScreen));
      await tester.tap(find.text('Recent'));
      await tester.idle();
      expect(repo.opened, ['local-practice-Recent']);
      // Inspect the actual route before the native video plugin mounts.
      final player = routes.last.builder(setup) as PracticePlayerScreen;
      expect(player.mediaItem.localVideoPath, '/saved/Recent.mov');
      expect(player.mediaItem.cues.single.translatedText, 'Bonjour');
      expect(repo.deleted, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'a missing file allows retry and deleting the last item shows the empty state',
    (tester) async {
      await mount(tester);
      repo.missing = true;
      repo.videos.removeRange(1, 3);
      await tester.tap(find.text('Recent'));
      await tester.pumpAndSettle();
      expect(find.text('Missing video'), findsOneWidget);
      await revealDelete(tester, 'Recent');
      await tester.tap(find.byIcon(Icons.delete_outline_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(find.textContaining('without retranscribing'), findsOneWidget);
      expect(find.byIcon(Icons.video_library_outlined), findsOneWidget);
    },
  );
}
