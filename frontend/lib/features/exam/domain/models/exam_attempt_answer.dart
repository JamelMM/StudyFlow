class ExamAttemptAnswer {
  const ExamAttemptAnswer({
    required this.id,
    required this.examAttemptId,
    required this.practiceExamQuestionId,
    required this.selectedAnswerOptionId,
    required this.isCorrect,
  });

  final String id;
  final String examAttemptId;
  final String practiceExamQuestionId;
  final String selectedAnswerOptionId;
  final bool isCorrect;
}
