import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcards_stream_provider.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_library_screen.dart';
import 'package:frontend/features/quiz/application/providers/all_quizzes_stream_provider.dart';
import 'package:frontend/features/quiz/presentation/screens/quiz_library_screen.dart';
import 'package:frontend/features/seed_import/presentation/import_seed_screen.dart';
import 'package:frontend/features/study_content/application/providers/subjects_stream_provider.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  for (final (screen, icon) in [
    (const QuizLibraryScreen(), Icons.quiz_outlined),
    (const FlashcardLibraryScreen(), Icons.style_outlined),
  ]) {
    for (final locale in AppLocalizations.supportedLocales) {
      for (final hasSubjects in [false, true]) {
        testWidgets(
          '${screen.runtimeType} empty state in $locale (subjects: $hasSubjects)',
          (tester) async {
            await tester.pumpWidget(
              ProviderScope(
                overrides: [
                  subjectsStreamProvider.overrideWith(
                    (ref) => Stream.value([
                      if (hasSubjects)
                        Subject(
                          id: 'subject',
                          name: 'Study subject',
                          createdAt: DateTime(2026),
                        ),
                    ]),
                  ),
                  allQuizzesStreamProvider.overrideWith(
                    (ref) => Stream.value([]),
                  ),
                  allFlashcardsStreamProvider.overrideWith(
                    (ref) => Stream.value([]),
                  ),
                ],
                child: MaterialApp(
                  locale: locale,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                  home: screen,
                ),
              ),
            );
            await tester.pumpAndSettle();

            final emptyState = find.byType(EmptyStateMessage);
            final l10n = AppLocalizations.of(tester.element(emptyState));
            final isQuiz = screen is QuizLibraryScreen;
            expect(find.byIcon(icon), findsOneWidget);
            expect(
              find.text(
                isQuiz ? l10n.noQuizzesAvailable : l10n.noFlashcardsAvailable,
              ),
              findsOneWidget,
            );
            expect(
              find.text(
                isQuiz
                    ? l10n.importQuizzesToGetStarted
                    : l10n.importFlashcardsToGetStarted,
              ),
              findsOneWidget,
            );
            await tester.tap(
              find.widgetWithText(FilledButton, l10n.importSeed),
            );
            await tester.pumpAndSettle();
            expect(find.byType(ImportSeedScreen), findsOneWidget);
          },
        );
      }
    }
  }
}
