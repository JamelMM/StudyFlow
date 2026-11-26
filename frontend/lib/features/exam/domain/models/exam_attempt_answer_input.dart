class ExamAttemptAnswerInput {
  const ExamAttemptAnswerInput({
    required this.practiceExamQuestionId,
    required this.selectedAnswerOptionId,
    required this.isCorrect,
  });

  final String practiceExamQuestionId;
  final String selectedAnswerOptionId;
  final bool isCorrect;
}
