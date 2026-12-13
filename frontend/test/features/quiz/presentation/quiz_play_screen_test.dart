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
  for (final size in [const Size(1024, 600), const Size(390, 844)]) {
    testWidgets('separates quiz navigation from content at $size', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final date = DateTime(2026);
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
                    markdownText: 'Sample question',
                    explanationMarkdown: 'Sample explanation',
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
      double gapAfter(Finder content) =>
          tester.getTopLeft(next).dy - tester.getBottomLeft(content).dy;

      expect(gapAfter(answer), greaterThanOrEqualTo(24));
      await tester.tap(find.byType(ListTile));
      await tester.pumpAndSettle();
      expect(
        gapAfter(find.byType(QuestionExplanationCard)),
        greaterThanOrEqualTo(24),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
