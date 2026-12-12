import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/providers/all_exam_attempt_answers_stream_provider.dart';
import 'package:frontend/features/exam/application/providers/all_practice_exam_questions_stream_provider.dart';
import 'package:frontend/features/exam/application/services/weakness_service.dart';
import 'package:frontend/features/exam/application/use_cases/weakness_overview.dart';
import 'package:frontend/features/study_content/application/providers/all_subtopics_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/all_topics_stream_provider.dart';

final weaknessOverviewProvider = Provider<AsyncValue<WeaknessOverview>>((ref) {
  final answersAsync = ref.watch(allExamAttemptAnswersStreamProvider);
  final questionsAsync = ref.watch(allPracticeExamQuestionsStreamProvider);
  final topicsAsync = ref.watch(allTopicsStreamProvider);
  final subtopicsAsync = ref.watch(allSubtopicsStreamProvider);

  return answersAsync.when(
    loading: () => const AsyncLoading(),
    error: AsyncError.new,
    data: (answers) => questionsAsync.when(
      loading: () => const AsyncLoading(),
      error: AsyncError.new,
      data: (questions) => topicsAsync.when(
        loading: () => const AsyncLoading(),
        error: AsyncError.new,
        data: (topics) => subtopicsAsync.when(
          loading: () => const AsyncLoading(),
          error: AsyncError.new,
          data: (subtopics) {
            final report = const WeaknessService().calculate(
              answers: answers,
              questions: questions,
              subtopics: subtopics,
            );

            return AsyncData(
              WeaknessOverview(
                report: report,
                topics: topics,
                subtopics: subtopics,
              ),
            );
          },
        ),
      ),
    ),
  );
});
