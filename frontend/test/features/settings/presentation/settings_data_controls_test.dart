import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/database/studyflow_schemas.dart';
import 'package:frontend/features/settings/application/providers/clear_study_content_provider.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';
import 'package:frontend/features/settings/presentation/screens/settings_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tostore/tostore.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('clears a disposable database without dropping its schema', () async {
    final db = await ToStore.memory(
      dbName: 'studyflow_clear_content_test',
      schemas: studyFlowSchemas,
    );
    addTearDown(db.close);
    final createdAt = DateTime.utc(2026).toIso8601String();
    final subject = await db.insert('subjects', {
      'id': '1760000000001',
      'name': 'Test subject',
      'createdAt': createdAt,
    });
    expect(subject.hasErrors, isFalse, reason: subject.message);
    final topic = await db.insert('topics', {
      'id': '1760000000002',
      'name': 'Test topic',
      'createdAt': createdAt,
      'subjectId': subject.firstPrimaryKey.toString(),
    });
    expect(topic.hasErrors, isFalse, reason: topic.message);
    expect((await db.query('topics')).data, hasLength(1));

    await clearStudyContentTables(db);

    for (final table in studyFlowSchemas) {
      final result = await db.query(table.name);
      expect(result.isSuccess, isTrue, reason: table.name);
      expect(result.data, isEmpty, reason: table.name);
    }
    final freshSubject = await db.insert('subjects', {
      'id': '1760000000003',
      'name': 'Can import again',
      'createdAt': createdAt,
    });
    expect(freshSubject.hasErrors, isFalse, reason: freshSubject.message);
  });

  test('bundles both legal texts for every supported language', () async {
    for (final locale in AppLocalizations.supportedLocales) {
      final folder = 'assets/legal/${locale.languageCode}';
      for (final (name, expected) in [
        ('impressum', '18'),
        ('privacy', 'GitHub Pages'),
      ]) {
        final markdown = await rootBundle.loadString('$folder/$name.md');
        expect(markdown, contains(expected));
        expect(markdown, contains('jamelmota@protonmail.com'));
        if (name == 'privacy') expect(markdown, isNot(contains('[')));
      }
    }
  });

  testWidgets('requires confirmation before deleting study data', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'selected_locale': 'en',
      'selected_theme_mode': 'dark',
    });
    final prefs = await SharedPreferences.getInstance();
    var deletions = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          clearStudyContentProvider.overrideWithValue(() async {
            deletions++;
          }),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SettingsScreen(),
        ),
      ),
    );
    final l10n = AppLocalizations.of(
      tester.element(find.byType(SettingsScreen)),
    );
    final button = find.text(l10n.deleteAllContent);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(deletions, 0);
    await tester.tap(find.text(l10n.cancel));
    await tester.pumpAndSettle();
    expect(deletions, 0);

    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.delete));
    await tester.pumpAndSettle();
    expect(deletions, 1);
    expect(find.text(l10n.allContentDeleted), findsOneWidget);
    expect(prefs.getString('selected_locale'), 'en');
    expect(prefs.getString('selected_theme_mode'), 'dark');
  });
}
