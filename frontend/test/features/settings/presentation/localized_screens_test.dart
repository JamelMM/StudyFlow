import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/seed_import/application/seed_input_issue.dart';
import 'package:frontend/features/seed_import/presentation/import_seed_screen.dart';
import 'package:frontend/features/seed_import/presentation/seed_input_issue_message.dart';
import 'package:frontend/features/study_content/presentation/screens/new_subject.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/presentation/widgets/study_note_list_item.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  testWidgets('note actions are localized without changing the note name', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: StudyNoteListItem(
            note: StudyNote(
              id: 'note',
              subtopicId: 'subtopic',
              name: 'Netzwerke',
              markdownText: 'Netzwerke',
              createdAt: DateTime(2026),
            ),
            onTap: () {},
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();

    expect(find.text('Editar'), findsOneWidget);
    expect(find.text('Eliminar'), findsOneWidget);
    expect(find.text('Netzwerke'), findsOneWidget);
  });

  testWidgets('subject creation and its validation use Spanish', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: NewSubject(onAddSubject: (_) {})),
      ),
    );
    await tester.tap(find.text('Guardar asignatura'));
    await tester.pumpAndSettle();

    expect(find.text('Datos no válidos'), findsOneWidget);
    expect(find.text('Introduce un nombre válido.'), findsOneWidget);
    expect(find.text('Aceptar'), findsOneWidget);
  });

  testWidgets('import form and its empty input feedback use German', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          locale: Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ImportSeedScreen(),
        ),
      ),
    );
    expect(find.text('Lernmaterial importieren'), findsOneWidget);
    expect(find.text('JSON-Datei importieren'), findsOneWidget);

    await tester.tap(find.text('Lerninhalte importieren'));
    await tester.pumpAndSettle();
    expect(find.text('Füge vor dem Import JSON-Inhalte ein.'), findsOneWidget);
  });

  test('import validation preserves original names in translated messages', () {
    final german = lookupAppLocalizations(const Locale('de'));
    const issue = SeedInputIssue(
      SeedInputProblem.unknownQuestionSubtopic,
      name: 'SQL',
      parent: 'Datenbanken',
    );

    expect(
      seedInputIssueMessage(german, issue),
      'Eine Frage verweist auf das unbekannte Unterthema „SQL“ im Thema „Datenbanken“.',
    );
  });
}
