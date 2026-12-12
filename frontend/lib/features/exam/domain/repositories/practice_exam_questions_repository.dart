import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';

abstract class PracticeExamQuestionsRepository {
  Future<List<PracticeExamQuestion>> getQuestionsByPracticeExamId(
    String practiceExamId,
  );

  Stream<List<PracticeExamQuestion>> watchQuestionsByPracticeExamId(
    String practiceExamId,
  );

  Stream<List<PracticeExamQuestion>> watchAllQuestions();

  Future<PracticeExamQuestion> addQuestion({
    required String practiceExamId,
    required String markdownText,
    String? subtopicId,
    String? explanationMarkdown,
  });

  Future<void> updateQuestion({
    required String id,
    required String markdownText,
    String? subtopicId,
    String? explanationMarkdown,
  });

  Future<void> removeQuestion(String id);
}
