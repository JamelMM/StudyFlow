import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/providers/exam_attempts_repository_provider.dart';
import 'package:frontend/features/exam/application/providers/practice_exams_repository_provider.dart';
import 'package:frontend/features/exam/application/use_cases/practice_exam_attempt_summary.dart';

final examSectionAttemptsProvider = FutureProvider.autoDispose
    .family<List<PracticeExamAttemptSummary>, String>((ref, examSectionId) async {
      final practiceExamsRepository = ref.watch(
        practiceExamsRepositoryProvider,
      );
      final examAttemptsRepository = ref.watch(examAttemptsRepositoryProvider);
      final practiceExams = await practiceExamsRepository
          .getPracticeExamsBySectionId(examSectionId);
      final summaries = <PracticeExamAttemptSummary>[];

      for (final practiceExam in practiceExams) {
        final attempts = await examAttemptsRepository
            .getAttemptsByPracticeExamId(practiceExam.id);

        summaries.addAll(
          attempts.map(
            (attempt) => PracticeExamAttemptSummary(
              attempt: attempt,
              practiceExam: practiceExam,
            ),
          ),
        );
      }

      summaries.sort(
        (a, b) => b.attempt.completedAt.compareTo(a.attempt.completedAt),
      );

      return summaries;
    });
