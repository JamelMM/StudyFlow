import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/widgets/answer_option_markdown.dart';
import 'package:frontend/features/exam/application/providers/load_practice_exam_play_data_provider.dart';
import 'package:frontend/features/exam/application/use_cases/practice_exam_play_data.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_answer_option.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exam_play_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  testWidgets('hides Previous only on the first exam question', (tester) async {
    final date = DateTime(2026);
    final questions = [
      for (final id in ['1', '2', '3'])
        PracticeExamQuestion(
          id: id,
          practiceExamId: 'exam',
          markdownText: 'Question $id',
          createdAt: date,
        ),
    ];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          practiceExamPlayDataProvider('exam').overrideWith(
            (ref) async => PracticeExamPlayData(
              questions: questions,
              answerOptionsByQuestionId: {
                for (final question in questions)
                  question.id: [
                    PracticeExamAnswerOption(
                      id: 'answer-${question.id}',
                      practiceExamQuestionId: question.id,
                      isCorrect: true,
                      markdownText: 'Sample answer',
                      createdAt: date,
                    ),
                  ],
              },
            ),
          ),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PracticeExamPlayScreen(
            practiceExam: PracticeExam(
              id: 'exam',
              examSectionId: 'ap1',
              name: 'Sample exam',
              passingPercentage: 50,
              createdAt: date,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final previous = find.widgetWithText(OutlinedButton, 'Previous');
    final next = find.widgetWithText(FilledButton, 'Next');
    final nextPosition = tester.getRect(next);
    expect(previous, findsNothing);
    expect(tester.widget<FilledButton>(next).onPressed, isNull);

    await tester.tap(find.byType(AnswerOptionMarkdown));
    await tester.pumpAndSettle();
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(previous, findsOneWidget);
    expect(tester.getRect(next), nextPosition);

    await tester.tap(previous);
    await tester.pumpAndSettle();
    expect(previous, findsNothing);
    expect(tester.getRect(next), nextPosition);
  });
}
