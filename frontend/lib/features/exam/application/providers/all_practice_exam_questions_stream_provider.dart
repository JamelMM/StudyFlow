import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/providers/practice_exam_questions_repository_provider.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';

final allPracticeExamQuestionsStreamProvider =
    StreamProvider<List<PracticeExamQuestion>>((ref) {
      final repository = ref.watch(practiceExamQuestionsRepositoryProvider);

      return repository.watchAllQuestions();
    });
