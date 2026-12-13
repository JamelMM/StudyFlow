import 'package:frontend/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/quiz/presentation/screens/quiz_subtopic_selection_sheet.dart';

void main() {
  testWidgets('subtopic selection requires at least one selection', (
    tester,
  ) async {
    final subtopics = [
      Subtopic(
        id: 'subtopic-1',
        topicId: 'topic-1',
        name: 'OOP',
        createdAt: DateTime(2026),
      ),
      Subtopic(
        id: 'subtopic-2',
        topicId: 'topic-1',
        name: 'Testing',
        createdAt: DateTime(2026),
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,

        home: Scaffold(body: QuizSubtopicSelectionSheet(subtopics: subtopics)),
      ),
    );

    expect(find.text('OOP'), findsOneWidget);
    expect(find.text('Testing'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNotNull,
    );

    await tester.tap(find.text('Clear all'));
    await tester.pump();

    expect(find.text('Select all'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
  });

  testWidgets('subtopic selection title is readable in dark mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,

        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: ThemeMode.dark,
        home: const Scaffold(body: QuizSubtopicSelectionSheet(subtopics: [])),
      ),
    );

    final title = tester.widget<Text>(find.text('Choose subtopics'));

    expect(title.style?.color, darkColorScheme.onSurface);
  });

  testWidgets('Spanish quiz actions fit in a narrow dark bottom sheet', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Set<String>? selected;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        darkTheme: darkTheme,
        themeMode: ThemeMode.dark,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                selected = await showModalBottomSheet<Set<String>>(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => QuizSubtopicSelectionSheet(
                    subtopics: [
                      Subtopic(
                        id: 'http',
                        topicId: 'web',
                        name: 'HTTP y comunicación entre aplicaciones',
                        createdAt: DateTime(2026),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Open selector'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open selector'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Cancelar').hitTestable(), findsOneWidget);
    expect(find.text('Quitar selección').hitTestable(), findsOneWidget);

    await tester.tap(find.text('Iniciar cuestionario'));
    await tester.pumpAndSettle();
    expect(selected, {'http'});
  });
}
