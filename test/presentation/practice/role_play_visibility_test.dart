import 'dart:io';

import 'package:app/core/apple_system_version.dart';
import 'package:app/infrastructure/practice_translation_preferences.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:app/presentation/practice/role_play_translation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _Preferences extends PracticeTranslationPreferences {
  _Preferences() : super(file: () async => throw UnimplementedError());
  String? visible;
  @override
  Future<String?> visibleTarget(String owner, String language) async => visible;
  @override
  Future<String?> load(String owner, String language) async => null;
  @override
  Future<void> saveWithVisibility(
    String owner,
    String language,
    String target, {
    required bool visible,
  }) async {
    expect(owner, 'learner');
    expect(language, 'role-play:en');
    this.visible = visible ? target : null;
  }
}

void main() {
  test(
    'remember last language separately from visibility on disk across restarts',
    () async {
      final dir = await Directory.systemTemp.createTemp('role-pref');
      addTearDown(() => dir.delete(recursive: true));
      PracticeTranslationPreferences reopen() => PracticeTranslationPreferences(
        file: () async => File('${dir.path}/prefs.json'),
      );
      const key = 'role-play:en';
      await reopen().saveWithVisibility('one', key, 'fr', visible: true);
      expect(await reopen().visibleTarget('one', key), 'fr');
      expect(await reopen().visibleTarget('two', key), isNull);
      expect(await reopen().visibleTarget('one', 'role-play:ja'), isNull);
      await reopen().saveWithVisibility('one', key, 'fr', visible: false);
      expect(await reopen().visibleTarget('one', key), isNull);
      expect(await reopen().load('one', key), 'fr');
    },
  );

  testWidgets('enable, reopen without pausing, hide and reopen hidden', (
    tester,
  ) async {
    translationCapabilityForTesting = true;
    addTearDown(() => translationCapabilityForTesting = null);
    final prefs = _Preferences();
    var pauses = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('bantera/translation'),
      (call) async {
        expect(call.method, 'getSupportedTranslationLocales');
        return [
          {'identifier': 'fr', 'displayName': 'French', 'isInstalled': true},
        ];
      },
    );
    RolePlayTranslation? value;
    Future<void> reopen() async {
      await tester.pumpWidget(const SizedBox.shrink());
      value?.dispose();
      value = null;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => RolePlayTranslationAction(
                owner: 'learner',
                source: 'en-US',
                value: value,
                pause: () async {
                  pauses++;
                },
                preferences: prefs,
                onChanged: (next) {
                  value?.dispose();
                  setState(() => value = next);
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await reopen();
    await tester.tap(find.byKey(const ValueKey('role-translate')));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('French').first);
    await tester.pumpAndSettle();
    expect(prefs.visible, 'fr');
    await reopen();
    expect(value?.language.identifier, 'fr');
    expect(pauses, 1);
    await tester.tap(find.byKey(const ValueKey('role-hide-translation')));
    await tester.pumpAndSettle();
    await reopen();
    expect(value, isNull);
    expect(pauses, 1);
  });
}
