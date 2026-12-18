import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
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
  testWidgets('disables Previous only on the first exam question', (
    tester,
  ) async {
    final date = DateTime(2026);
    final questions = [
      for (final id in ['1', '2', '3'])
        PracticeExamQuestion(
          id: id,
          practiceExamId: 'exam',
          markdownText: 'Question $id with `[akku < 20]`',
          explanationMarkdown: 'Use `[else]`.',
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
    expect(tester.widget<OutlinedButton>(previous).onPressed, isNull);
    expect(tester.widget<FilledButton>(next).onPressed, isNull);
    final question = find.byWidgetPredicate(
      (widget) => widget is MarkdownBody && widget.data.contains('[akku < 20]'),
    );
    final questionStyle = tester.widget<MarkdownBody>(question).styleSheet!;
    expect(questionStyle.code?.backgroundColor, Colors.transparent);
    expect(questionStyle.code?.color, questionStyle.p?.color);

    await tester.tap(
      find
          .ancestor(
            of: find.byType(AnswerOptionMarkdown),
            matching: find.byType(InkWell),
          )
          .first,
    );
    await tester.pumpAndSettle();
    final explanation = find.byWidgetPredicate(
      (widget) => widget is MarkdownBody && widget.data.contains('[else]'),
    );
    final explanationStyle = tester
        .widget<MarkdownBody>(explanation)
        .styleSheet!;
    expect(explanationStyle.code?.backgroundColor, Colors.transparent);
    expect(explanationStyle.code?.color, explanationStyle.p?.color);
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(tester.widget<OutlinedButton>(previous).onPressed, isNotNull);
    expect(tester.getRect(next), nextPosition);

    await tester.tap(previous);
    await tester.pumpAndSettle();
    expect(tester.widget<OutlinedButton>(previous).onPressed, isNull);
    expect(tester.getRect(next), nextPosition);
  });

  testWidgets('stacks exam answers unless the window is wide and short', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1600, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final date = DateTime(2026);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          practiceExamPlayDataProvider('exam').overrideWith(
            (ref) async => PracticeExamPlayData(
              questions: [
                PracticeExamQuestion(
                  id: 'question',
                  practiceExamId: 'exam',
                  markdownText: 'Sample question',
                  createdAt: date,
                ),
              ],
              answerOptionsByQuestionId: {
                'question': [
                  PracticeExamAnswerOption(
                    id: 'answer',
                    practiceExamQuestionId: 'question',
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

    final question = find.byWidgetPredicate(
      (widget) => widget is MarkdownBody && widget.data == 'Sample question',
    );
    final answer = find.byType(AnswerOptionMarkdown);
    expect(
      tester.getTopLeft(answer).dy,
      greaterThan(tester.getBottomLeft(question).dy),
    );

    tester.view.physicalSize = const Size(820, 360);
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(answer).dx,
      greaterThan(tester.getTopRight(question).dx),
    );
    expect(tester.takeException(), isNull);
  });
}
