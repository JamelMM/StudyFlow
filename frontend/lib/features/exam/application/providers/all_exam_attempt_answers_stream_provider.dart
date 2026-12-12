import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/providers/exam_attempts_repository_provider.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer.dart';

final allExamAttemptAnswersStreamProvider =
    StreamProvider<List<ExamAttemptAnswer>>((ref) {
      final repository = ref.watch(examAttemptsRepositoryProvider);

      return repository.watchAllAnswers();
    });
