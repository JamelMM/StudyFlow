import 'package:frontend/features/exam/domain/models/exam_attempt.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer_input.dart';

abstract class ExamAttemptsRepository {
  Future<ExamAttempt> saveCompletedAttempt({
    required String practiceExamId,
    required DateTime startedAt,
    required DateTime completedAt,
    required List<ExamAttemptAnswerInput> answers,
  });

  Future<List<ExamAttempt>> getAttemptsByPracticeExamId(String practiceExamId);

  Stream<List<ExamAttempt>> watchAttemptsByPracticeExamId(
    String practiceExamId,
  );

  Future<List<ExamAttemptAnswer>> getAnswersByAttemptId(String examAttemptId);

  Stream<List<ExamAttemptAnswer>> watchAllAnswers();

  Future<void> removeAttempt(String id);

  Future<void> removeAttemptsByPracticeExamId(String practiceExamId);
}
