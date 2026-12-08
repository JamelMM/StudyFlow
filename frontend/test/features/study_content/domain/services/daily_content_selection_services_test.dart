import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/services/daily_flashcard_selection_service.dart';
import 'package:frontend/features/quiz/application/use_cases/select_daily_quizzes.dart';
import 'package:frontend/features/quiz/domain/models/quiz.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

void main() {
  final topics = [
    _topic('topic-a', 'subject-a'),
    _topic('topic-b', 'subject-b'),
  ];
  final subtopics = [
    _subtopic('subtopic-a', 'topic-a'),
    _subtopic('subtopic-b', 'topic-b'),
  ];

  group('DailyFlashcardSelectionService', () {
    const service = DailyFlashcardSelectionService();
    final flashcards = [
      _flashcard('card-a', 'subtopic-a'),
      _flashcard('card-b', 'subtopic-b'),
    ];

    test('uses every subject when no subject is selected', () {
      final result = service.selectCardsForDate(
        flashcards: flashcards,
        subtopics: subtopics,
        topics: topics,
        selectedSubjectIds: const {},
        date: DateTime(2026, 12, 8),
      );

      expect(result.map((card) => card.id).toSet(), {'card-a', 'card-b'});
    });

    test('only uses cards from selected subjects', () {
      final result = service.selectCardsForDate(
        flashcards: flashcards,
        subtopics: subtopics,
        topics: topics,
        selectedSubjectIds: const {'subject-a'},
        date: DateTime(2026, 12, 8),
      );

      expect(result.map((card) => card.id), ['card-a']);
    });
  });

  group('SelectDailyQuizzes', () {
    const selectDailyQuizzes = SelectDailyQuizzes();
    final quizzes = [_quiz('quiz-a', 'topic-a'), _quiz('quiz-b', 'topic-b')];

    test('uses every subject when no subject is selected', () {
      final result = selectDailyQuizzes(
        quizzes: quizzes,
        topics: topics,
        selectedSubjectIds: const {},
        date: DateTime(2026, 12, 8),
      );

      expect(result.map((quiz) => quiz.id).toSet(), {'quiz-a', 'quiz-b'});
    });

    test('only uses quizzes from selected subjects', () {
      final result = selectDailyQuizzes(
        quizzes: quizzes,
        topics: topics,
        selectedSubjectIds: const {'subject-b'},
        date: DateTime(2026, 12, 8),
      );

      expect(result.map((quiz) => quiz.id), ['quiz-b']);
    });
  });
}

Topic _topic(String id, String subjectId) {
  return Topic(
    id: id,
    subjectId: subjectId,
    name: id,
    createdAt: DateTime(2026),
  );
}

Subtopic _subtopic(String id, String topicId) {
  return Subtopic(
    id: id,
    topicId: topicId,
    name: id,
    createdAt: DateTime(2026),
  );
}

Flashcard _flashcard(String id, String subtopicId) {
  return Flashcard(
    id: id,
    subtopicId: subtopicId,
    frontMarkdown: id,
    backMarkdown: 'Answer for $id',
    createdAt: DateTime(2026),
  );
}

Quiz _quiz(String id, String topicId) {
  return Quiz(id: id, topicId: topicId, name: id, createdAt: DateTime(2026));
}
