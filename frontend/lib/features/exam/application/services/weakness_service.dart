import 'package:frontend/features/exam/application/services/weakness_report.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';

class WeaknessService {
  const WeaknessService({
    this.minimumAnswers = 3,
    this.weakAccuracyThreshold = 0.5,
    this.masteredAccuracyThreshold = 0.8,
  }) : assert(minimumAnswers > 0),
       assert(weakAccuracyThreshold >= 0 && weakAccuracyThreshold <= 1),
       assert(masteredAccuracyThreshold >= 0 && masteredAccuracyThreshold <= 1),
       assert(weakAccuracyThreshold < masteredAccuracyThreshold);

  final int minimumAnswers;
  final double weakAccuracyThreshold;
  final double masteredAccuracyThreshold;

  WeaknessReport calculate({
    required List<ExamAttemptAnswer> answers,
    required List<PracticeExamQuestion> questions,
    required List<Subtopic> subtopics,
  }) {
    final questionsById = {
      for (final question in questions) question.id: question,
    };
    final subtopicsById = {
      for (final subtopic in subtopics) subtopic.id: subtopic,
    };
    final countsBySubtopicId = <String, _AnswerCounts>{};
    var unclassifiedAnswersCount = 0;

    for (final answer in answers) {
      final question = questionsById[answer.practiceExamQuestionId];
      final subtopicId = question?.subtopicId;
      final subtopic = subtopicId == null ? null : subtopicsById[subtopicId];

      if (subtopic == null) {
        unclassifiedAnswersCount++;
        continue;
      }

      final counts = countsBySubtopicId.putIfAbsent(
        subtopic.id,
        _AnswerCounts.new,
      );
      counts.add(answer.isCorrect);
    }

    final subtopicPerformances = countsBySubtopicId.entries.map((entry) {
      final subtopic = subtopicsById[entry.key]!;
      final counts = entry.value;

      return SubtopicPerformance(
        subtopicId: subtopic.id,
        topicId: subtopic.topicId,
        correctAnswersCount: counts.correct,
        totalAnswers: counts.total,
        status: _statusFor(counts),
      );
    }).toList()..sort((a, b) => a.subtopicId.compareTo(b.subtopicId));

    final countsByTopicId = <String, _AnswerCounts>{};

    for (final subtopicPerformance in subtopicPerformances) {
      final counts = countsByTopicId.putIfAbsent(
        subtopicPerformance.topicId,
        _AnswerCounts.new,
      );
      counts.addCounts(
        correct: subtopicPerformance.correctAnswersCount,
        total: subtopicPerformance.totalAnswers,
      );
    }

    final topicPerformances = countsByTopicId.entries.map((entry) {
      final counts = entry.value;

      return TopicPerformance(
        topicId: entry.key,
        correctAnswersCount: counts.correct,
        totalAnswers: counts.total,
        status: _statusFor(counts),
      );
    }).toList()..sort((a, b) => a.topicId.compareTo(b.topicId));

    return WeaknessReport(
      subtopics: List.unmodifiable(subtopicPerformances),
      topics: List.unmodifiable(topicPerformances),
      unclassifiedAnswersCount: unclassifiedAnswersCount,
    );
  }

  LearningStatus _statusFor(_AnswerCounts counts) {
    if (counts.total < minimumAnswers) {
      return LearningStatus.insufficientData;
    }

    final accuracy = counts.correct / counts.total;

    if (accuracy <= weakAccuracyThreshold) {
      return LearningStatus.weak;
    }

    if (accuracy < masteredAccuracyThreshold) {
      return LearningStatus.progressing;
    }

    return LearningStatus.mastered;
  }
}

class _AnswerCounts {
  int correct = 0;
  int total = 0;

  void add(bool isCorrect) {
    total++;

    if (isCorrect) {
      correct++;
    }
  }

  void addCounts({required int correct, required int total}) {
    this.correct += correct;
    this.total += total;
  }
}
