import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/widgets/question_explanation_card.dart';
import 'package:frontend/features/quiz/application/providers/load_quiz_play_data_provider.dart';
import 'package:frontend/features/quiz/application/use_cases/quiz_play_data.dart';
import 'package:frontend/features/quiz/domain/models/answer_option.dart';
import 'package:frontend/features/quiz/domain/models/question.dart';
import 'package:frontend/features/quiz/domain/models/quiz.dart';
import 'package:frontend/features/quiz/presentation/screens/quiz_play_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  for (final size in [
    const Size(1600, 900),
    const Size(1600, 600),
    const Size(1024, 600),
    const Size(390, 844),
  ]) {
    testWidgets('separates quiz navigation from content at $size', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final date = DateTime(2026);
      final isDesktop = size.width == 1600;
      final hasLongExplanation = isDesktop && size.height == 600;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            quizPlayDataProvider('quiz').overrideWith(
              (ref) async => QuizPlayData(
                questions: [
                  Question(
                    id: 'question',
                    quizId: 'quiz',
                    subtopicId: 'subtopic',
                    markdownText: hasLongExplanation
                        ? List.filled(8, 'Sample question').join('\n\n')
                        : 'Sample question',
                    explanationMarkdown: hasLongExplanation
                        ? List.filled(60, 'Sample explanation').join('\n\n')
                        : 'Sample explanation',
                    createdAt: date,
                  ),
                ],
                answerOptionsByQuestionId: {
                  'question': [
                    AnswerOption(
                      id: 'answer',
                      questionId: 'question',
                      markdownText: 'Sample answer',
                      isCorrect: true,
                      createdAt: date,
                    ),
                  ],
                },
              ),
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: QuizPlayScreen(
              quiz: Quiz(
                id: 'quiz',
                topicId: 'topic',
                name: 'Sample quiz',
                createdAt: date,
              ),
              selectedSubtopicIds: const {'subtopic'},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final answer = find.ancestor(
        of: find.byType(ListTile),
        matching: find.byType(Card),
      );
      final next = find.byType(FilledButton);
      final counter = find.text('Question 1 of 1');
      final appBar = find.byType(AppBar);
      double gapAfter(Finder content) =>
          tester.getTopLeft(next).dy - tester.getBottomLeft(content).dy;

      expect(gapAfter(answer), greaterThanOrEqualTo(24));
      if (isDesktop) {
        if (!hasLongExplanation) {
          final topGap =
              tester.getTopLeft(counter).dy - tester.getBottomLeft(appBar).dy;
          final bottomGap = size.height - tester.getBottomLeft(next).dy;
          expect(topGap, greaterThan(100));
          expect(topGap, closeTo(bottomGap, 32));
        }
        expect(tester.getCenter(answer).dx, closeTo(size.width / 2, 1));
        expect(tester.getSize(answer).width, lessThanOrEqualTo(840));
      }
      await tester.tap(find.byType(ListTile));
      await tester.pumpAndSettle();
      expect(
        gapAfter(find.byType(QuestionExplanationCard)),
        greaterThanOrEqualTo(24),
      );
      if (hasLongExplanation) {
        expect(
          tester.getTopLeft(counter).dy - tester.getBottomLeft(appBar).dy,
          inInclusiveRange(12, 20),
        );
        expect(next.hitTestable(), findsNothing);
        await tester.ensureVisible(next);
        await tester.pumpAndSettle();
        expect(next.hitTestable(), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }
}
