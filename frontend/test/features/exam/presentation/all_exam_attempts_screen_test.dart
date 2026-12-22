import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/application/providers/exam_section_attempts_provider.dart';
import 'package:frontend/features/exam/application/providers/exam_sections_stream_provider.dart';
import 'package:frontend/features/exam/application/use_cases/practice_exam_attempt_summary.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt.dart';
import 'package:frontend/features/exam/domain/models/exam_section.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';
import 'package:frontend/features/exam/presentation/screens/exam_attempts_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  final date = DateTime.utc(2026, 12, 21);
  final exams = ['AP1', 'AP2', 'WiSo'];

  testWidgets('shows attempts across all sections, newest first', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          examSectionsStreamProvider.overrideWith(
            (ref) => Stream.value([
              for (final exam in exams)
                ExamSection(id: exam, name: exam, createdAt: date),
            ]),
          ),
          for (final (index, exam) in exams.indexed)
            examSectionAttemptsProvider(exam).overrideWith(
              (ref) async => [
                PracticeExamAttemptSummary(
                  attempt: ExamAttempt(
                    id: '$exam-attempt',
                    practiceExamId: exam,
                    startedAt: date,
                    completedAt: date.add(Duration(hours: index + 1)),
                    correctAnswersCount: 6,
                    totalQuestions: 10,
                  ),
                  practiceExam: PracticeExam(
                    id: exam,
                    examSectionId: exam,
                    name: '$exam mock exam',
                    passingPercentage: 50,
                    createdAt: date,
                  ),
                ),
              ],
            ),
        ],
        child: _app(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Exam history'), findsOneWidget);
    final positions = [
      for (final exam in exams)
        tester.getTopLeft(find.text('$exam mock exam')).dy,
    ];
    expect(positions[2], lessThan(positions[1]));
    expect(positions[1], lessThan(positions[0]));
  });

  testWidgets('shows an empty history when there are no exam sections', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          examSectionsStreamProvider.overrideWith((ref) => Stream.value([])),
        ],
        child: _app(),
      ),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(ExamAttemptsScreen));
    expect(
      find.text(AppLocalizations.of(context).noAttemptsYet),
      findsOneWidget,
    );
  });
}

Widget _app() => const MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: Locale('en'),
  home: ExamAttemptsScreen.all(),
);
