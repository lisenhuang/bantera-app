import 'dart:io';
import 'package:app/infrastructure/app_storage_service.dart';
import 'package:app/infrastructure/local_practice_repository.dart';
import 'package:app/domain/models/models.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:app/presentation/profile/storage_cache_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Videos extends ChangeNotifier implements LocalPracticeRepository {
  @override
  final List<LocalPracticeVideoSummary> videos = [
    LocalPracticeVideoSummary(
      id: 'sample',
      title: 'Saved movie',
      transcriptPreview: '',
      spokenLanguage: 'EN',
      accent: 'en',
      durationMs: 2608000,
      cueCount: 100,
      fileSizeBytes: 12300000,
      localVideoPath: '/local/sample.mov',
      translatedLanguage: null,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
      lastOpenedAt: null,
    ),
  ];
  @override
  Future<void> refreshForCurrentUser({bool showLoadingState = true}) async {}
  @override
  bool get isLoading => false;
  @override
  String? get errorMessage => null;
  @override
  Future<void> deleteVideo(String id) async {
    videos.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Storage extends AppStorageService {
  _Storage()
    : super(
        roots: [],
        temporary: Directory('/unused'),
        support: Directory('/unused'),
        clearImages: () async {},
        clearSnapshots: () async {},
      );
  int clears = 0;
  _Videos? repo;
  @override
  Future<StorageUsage> scan() async => StorageUsage({
    for (final category in StorageCategory.values) category: 12000000,
    if (repo != null)
      StorageCategory.practiceVideos: repo!.videos.fold<int>(
        0,
        (n, e) => n + e.fileSizeBytes,
      ),
  }, clears == 0 ? {StorageCategory.images: 12000000} : {});
  @override
  Future<StorageUsage> clearSafeCache() async {
    clears++;
    return scan();
  }
}

Widget app(
  Widget page, {
  Locale locale = const Locale('en'),
  double scale = 1,
}) => MaterialApp(
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
    child: child!,
  ),
  home: page,
);
void main() {
  testWidgets(
    'videos list actual sizes and confirmed deletion refreshes usage',
    (tester) async {
      final repo = _Videos();
      final service = _Storage()..repo = repo;
      await tester.pumpWidget(
        app(StorageCacheScreen(service: service, repository: repo)),
      );
      await tester.pumpAndSettle();
      expect(find.text('96.3 MB'), findsOneWidget);
      await tester.ensureVisible(find.text('Practice videos'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Practice videos'));
      await tester.pumpAndSettle();
      expect(find.text('Saved movie'), findsOneWidget);
      expect(find.text('12.3 MB'), findsNWidgets(2));
      final delete = find.byIcon(Icons.delete_outline_rounded);
      await tester.ensureVisible(delete);
      await tester.pumpAndSettle();
      await tester.tap(delete);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.videos, hasLength(1));
      await tester.tap(delete);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(repo.videos, isEmpty);
      expect(find.text('Saved movie'), findsNothing);
      await tester.drag(find.byType(ListView), const Offset(0, 900));
      await tester.pumpAndSettle();
      expect(find.text('84.0 MB'), findsOneWidget);
      expect(service.clears, 0);
    },
  );
  testWidgets('clearing requires confirmation and refreshes measured usage', (
    tester,
  ) async {
    final service = _Storage();
    await tester.pumpWidget(app(StorageCacheScreen(service: service)));
    await tester.pumpAndSettle();
    expect(find.text('96.0 MB'), findsOneWidget);
    await tester.tap(find.text('Clear cache').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(service.clears, 0);
    await tester.tap(find.text('Clear cache').first);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Clear cache').last);
    await tester.pumpAndSettle();
    expect(service.clears, 1);
    expect(find.text('Safe to clear: 0 MB'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton).first).onPressed,
      isNull,
    );
  });
  testWidgets(
    'storage categories fit small screens and large text in every locale',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      for (final locale in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(
          app(
            StorageCacheScreen(key: ValueKey(locale), service: _Storage()),
            locale: locale,
            scale: 2,
          ),
        );
        await tester.pumpAndSettle();
        await tester.drag(find.byType(ListView), const Offset(0, -450));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: locale.toLanguageTag());
      }
    },
  );
}
