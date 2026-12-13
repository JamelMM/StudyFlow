import 'package:frontend/core/assessment/assessment_issue.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exam_answer_options_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exam_questions_repository.dart';

class ValidatePracticeExamCanStart {
  const ValidatePracticeExamCanStart({
    required this.questionsRepository,
    required this.answerOptionsRepository,
  });

  final PracticeExamQuestionsRepository questionsRepository;
  final PracticeExamAnswerOptionsRepository answerOptionsRepository;

  Future<AssessmentIssue?> call(String practiceExamId) async {
    final questions = await questionsRepository.getQuestionsByPracticeExamId(
      practiceExamId,
    );

    if (questions.isEmpty) {
      return AssessmentIssue.examNeedsQuestion;
    }

    for (final question in questions) {
      final answerOptions = await answerOptionsRepository
          .getAnswerOptionsByQuestionId(question.id);

      if (answerOptions.length < minimumPracticeExamAnswerOptions) {
        return AssessmentIssue.examNeedsAnswerOptions;
      }

      final correctAnswersCount = answerOptions
          .where((answerOption) => answerOption.isCorrect)
          .length;

      if (correctAnswersCount != 1) {
        return AssessmentIssue.examNeedsOneCorrect;
      }
    }

    return null;
  }
}
