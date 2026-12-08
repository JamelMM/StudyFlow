import 'dart:math';

import 'package:frontend/features/quiz/domain/models/quiz.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

class SelectDailyQuizzes {
  const SelectDailyQuizzes();

  List<Quiz> call({
    required List<Quiz> quizzes,
    required List<Topic> topics,
    required Set<String> selectedSubjectIds,
    required DateTime date,
    int quizzesPerDay = 3,
  }) {
    if (quizzes.isEmpty || quizzesPerDay <= 0) {
      return [];
    }

    final topicSubjectById = {
      for (final topic in topics) topic.id: topic.subjectId,
    };

    final eligibleQuizzes = quizzes.where((quiz) {
      final subjectId = topicSubjectById[quiz.topicId];
      return subjectId != null &&
          (selectedSubjectIds.isEmpty ||
              selectedSubjectIds.contains(subjectId));
    }).toList()..sort((a, b) => a.id.compareTo(b.id));

    if (eligibleQuizzes.isEmpty) {
      return [];
    }

    final normalizedDate = DateTime(date.year, date.month, date.day);
    final elapsedDays = normalizedDate.difference(DateTime(2020, 1, 1)).inDays;
    final cycleDays = (eligibleQuizzes.length / quizzesPerDay).ceil();
    final cycleNumber = elapsedDays ~/ cycleDays;
    final dayInsideCycle = elapsedDays % cycleDays;
    final startIndex = dayInsideCycle * quizzesPerDay;

    eligibleQuizzes.shuffle(Random(cycleNumber));

    return eligibleQuizzes.skip(startIndex).take(quizzesPerDay).toList();
  }
}
