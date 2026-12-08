import 'dart:math';

import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

class DailyFlashcardSelectionService {
  const DailyFlashcardSelectionService();

  List<Flashcard> selectCardsForDate({
    required List<Flashcard> flashcards,
    required List<Subtopic> subtopics,
    required List<Topic> topics,
    required Set<String> selectedSubjectIds,
    required DateTime date,
    int cardsPerDay = 10,
  }) {
    if (flashcards.isEmpty || cardsPerDay <= 0) {
      return [];
    }

    final topicSubjectById = {
      for (final topic in topics) topic.id: topic.subjectId,
    };

    final subtopicTopicById = {
      for (final subtopic in subtopics) subtopic.id: subtopic.topicId,
    };

    final eligibleCards = flashcards.where((flashcard) {
      final topicId = subtopicTopicById[flashcard.subtopicId];
      final subjectId = topicId == null ? null : topicSubjectById[topicId];

      return subjectId != null &&
          (selectedSubjectIds.isEmpty ||
              selectedSubjectIds.contains(subjectId));
    }).toList()..sort((a, b) => a.id.compareTo(b.id));

    if (eligibleCards.isEmpty) {
      return [];
    }

    final normalizedDate = DateTime(date.year, date.month, date.day);

    final elapsedDays = normalizedDate.difference(DateTime(2020, 1, 1)).inDays;

    final cycleDays = (eligibleCards.length / cardsPerDay).ceil();

    final cycleNumber = elapsedDays ~/ cycleDays;
    final dayInsideCycle = elapsedDays % cycleDays;
    final startIndex = dayInsideCycle * cardsPerDay;

    eligibleCards.shuffle(Random(cycleNumber));

    return eligibleCards.skip(startIndex).take(cardsPerDay).toList();
  }
}
