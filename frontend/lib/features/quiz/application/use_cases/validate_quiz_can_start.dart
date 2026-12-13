import 'package:frontend/core/assessment/assessment_issue.dart';
import 'package:frontend/features/quiz/domain/repositories/answer_options_repository.dart';
import 'package:frontend/features/quiz/domain/repositories/questions_repository.dart';

class ValidateQuizCanStart {
  const ValidateQuizCanStart({
    required this.questionsRepository,
    required this.answerOptionsRepository,
  });

  final QuestionsRepository questionsRepository;
  final AnswerOptionsRepository answerOptionsRepository;

  Future<AssessmentIssue?> call(
    String quizId, {
    Set<String>? selectedSubtopicIds,
  }) async {
    final allQuestions = await questionsRepository.getQuestionsByQuizId(quizId);
    final questions = selectedSubtopicIds == null
        ? allQuestions
        : allQuestions
              .where(
                (question) => selectedSubtopicIds.contains(question.subtopicId),
              )
              .toList();

    if (questions.isEmpty) {
      return selectedSubtopicIds == null
          ? AssessmentIssue.quizNeedsQuestion
          : AssessmentIssue.selectedSubtopicsNeedQuestions;
    }

    for (final question in questions) {
      final answers = await answerOptionsRepository
          .getAnswerOptionsByQuestionId(question.id);

      if (answers.isEmpty) {
        return AssessmentIssue.questionNeedsAnswer;
      }

      final correctAnswersCount = answers
          .where((answer) => answer.isCorrect)
          .length;

      if (correctAnswersCount == 0) {
        return AssessmentIssue.questionNeedsCorrectAnswer;
      }

      if (correctAnswersCount > 1) {
        return AssessmentIssue.onlyOneCorrectAnswer;
      }
    }

    return null;
  }
}
