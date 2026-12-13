import 'package:frontend/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_study_screen.dart';

void main() {
  testWidgets('uses the wide flashcard layout without overflowing', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 360);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          home: FlashcardStudyScreen(
            flashcards: [
              Flashcard(
                id: 'flashcard-1',
                subtopicId: 'subtopic-1',
                frontMarkdown: 'What is encapsulation?',
                backMarkdown: 'Protecting state behind a public interface.',
                createdAt: DateTime(2026),
              ),
            ],
            subtopicName: 'OOP',
          ),
        ),
      ),
    );

    expect(find.text('Show answer'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Show answer'));
    await tester.pumpAndSettle();

    expect(find.text('Again'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
