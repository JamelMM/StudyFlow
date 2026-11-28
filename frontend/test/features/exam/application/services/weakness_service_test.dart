import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/application/services/weakness_report.dart';
import 'package:frontend/features/exam/application/services/weakness_service.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';

void main() {
  group('WeaknessService', () {
    const service = WeaknessService();

    test('aggregates accuracy by subtopic and topic', () {
      final report = service.calculate(
        answers: [
          _answer('a1', 'q1', isCorrect: true),
          _answer('a2', 'q1', isCorrect: true),
          _answer('a3', 'q1', isCorrect: false),
          _answer('a4', 'q2', isCorrect: false),
          _answer('a5', 'q2', isCorrect: false),
          _answer('a6', 'q2', isCorrect: false),
        ],
        questions: [
          _question('q1', subtopicId: 'subtopic-1'),
          _question('q2', subtopicId: 'subtopic-2'),
        ],
        subtopics: [
          _subtopic('subtopic-1', topicId: 'topic-1'),
          _subtopic('subtopic-2', topicId: 'topic-1'),
        ],
      );

      expect(report.subtopics, hasLength(2));
      expect(report.subtopics.first.correctAnswersCount, 2);
      expect(report.subtopics.first.totalAnswers, 3);
      expect(report.subtopics.first.accuracyPercentage, closeTo(66.67, 0.01));
      expect(report.subtopics.first.status, LearningStatus.progressing);
      expect(report.subtopics.last.status, LearningStatus.weak);

      expect(report.topics, hasLength(1));
      expect(report.topics.single.correctAnswersCount, 2);
      expect(report.topics.single.totalAnswers, 6);
      expect(report.topics.single.status, LearningStatus.weak);
    });

    test('does not classify a subtopic with insufficient evidence', () {
      final report = service.calculate(
        answers: [
          _answer('a1', 'q1', isCorrect: false),
          _answer('a2', 'q1', isCorrect: false),
        ],
        questions: [_question('q1', subtopicId: 'subtopic-1')],
        subtopics: [_subtopic('subtopic-1', topicId: 'topic-1')],
      );

      expect(
        report.subtopics.single.status,
        LearningStatus.insufficientData,
      );
      expect(report.topics.single.status, LearningStatus.insufficientData);
    });

    test('marks a subtopic as mastered from eighty percent accuracy', () {
      final report = service.calculate(
        answers: [
          _answer('a1', 'q1', isCorrect: true),
          _answer('a2', 'q1', isCorrect: true),
          _answer('a3', 'q1', isCorrect: true),
          _answer('a4', 'q1', isCorrect: true),
          _answer('a5', 'q1', isCorrect: false),
        ],
        questions: [_question('q1', subtopicId: 'subtopic-1')],
        subtopics: [_subtopic('subtopic-1', topicId: 'topic-1')],
      );

      expect(report.subtopics.single.status, LearningStatus.mastered);
    });

    test('counts answers that cannot be assigned to a known subtopic', () {
      final report = service.calculate(
        answers: [
          _answer('a1', 'missing-question', isCorrect: false),
          _answer('a2', 'q-without-subtopic', isCorrect: true),
          _answer('a3', 'q-unknown-subtopic', isCorrect: true),
        ],
        questions: [
          _question('q-without-subtopic'),
          _question('q-unknown-subtopic', subtopicId: 'missing-subtopic'),
        ],
        subtopics: const [],
      );

      expect(report.subtopics, isEmpty);
      expect(report.topics, isEmpty);
      expect(report.unclassifiedAnswersCount, 3);
    });
  });
}

ExamAttemptAnswer _answer(
  String id,
  String questionId, {
  required bool isCorrect,
}) {
  return ExamAttemptAnswer(
    id: id,
    examAttemptId: 'attempt-1',
    practiceExamQuestionId: questionId,
    selectedAnswerOptionId: 'option-$id',
    isCorrect: isCorrect,
  );
}

PracticeExamQuestion _question(String id, {String? subtopicId}) {
  return PracticeExamQuestion(
    id: id,
    practiceExamId: 'exam-1',
    subtopicId: subtopicId,
    markdownText: 'Question $id',
    createdAt: DateTime(2026),
  );
}

Subtopic _subtopic(String id, {required String topicId}) {
  return Subtopic(
    id: id,
    topicId: topicId,
    name: 'Subtopic $id',
    createdAt: DateTime(2026),
  );
}
