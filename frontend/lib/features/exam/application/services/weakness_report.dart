enum LearningStatus { insufficientData, weak, progressing, mastered }

class SubtopicPerformance {
  const SubtopicPerformance({
    required this.subtopicId,
    required this.topicId,
    required this.correctAnswersCount,
    required this.totalAnswers,
    required this.status,
  });

  final String subtopicId;
  final String topicId;
  final int correctAnswersCount;
  final int totalAnswers;
  final LearningStatus status;

  double get accuracy {
    if (totalAnswers == 0) {
      return 0;
    }

    return correctAnswersCount / totalAnswers;
  }

  double get accuracyPercentage => accuracy * 100;
}

class TopicPerformance {
  const TopicPerformance({
    required this.topicId,
    required this.correctAnswersCount,
    required this.totalAnswers,
    required this.status,
  });

  final String topicId;
  final int correctAnswersCount;
  final int totalAnswers;
  final LearningStatus status;

  double get accuracy {
    if (totalAnswers == 0) {
      return 0;
    }

    return correctAnswersCount / totalAnswers;
  }

  double get accuracyPercentage => accuracy * 100;
}

class WeaknessReport {
  const WeaknessReport({
    required this.subtopics,
    required this.topics,
    required this.unclassifiedAnswersCount,
  });

  final List<SubtopicPerformance> subtopics;
  final List<TopicPerformance> topics;
  final int unclassifiedAnswersCount;
}
