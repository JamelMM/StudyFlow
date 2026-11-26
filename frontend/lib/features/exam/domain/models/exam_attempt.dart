class ExamAttempt {
  const ExamAttempt({
    required this.id,
    required this.practiceExamId,
    required this.startedAt,
    required this.completedAt,
    required this.correctAnswersCount,
    required this.totalQuestions,
  });

  final String id;
  final String practiceExamId;
  final DateTime startedAt;
  final DateTime completedAt;
  final int correctAnswersCount;
  final int totalQuestions;

  double get percentage {
    if (totalQuestions == 0) {
      return 0;
    }

    return correctAnswersCount / totalQuestions * 100;
  }
}
