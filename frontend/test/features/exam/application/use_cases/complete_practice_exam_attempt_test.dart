import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/application/use_cases/complete_practice_exam_attempt.dart';
import 'package:frontend/features/exam/application/use_cases/practice_exam_play_data.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer_input.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_answer_option.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';
import 'package:frontend/features/exam/domain/repositories/exam_attempts_repository.dart';

void main() {
  group('CompletePracticeExamAttempt', () {
    test('converts selected options and saves the completed attempt', () async {
      final repository = _MemoryExamAttemptsRepository();
      final completeAttempt = CompletePracticeExamAttempt(
        examAttemptsRepository: repository,
      );
      final startedAt = DateTime(2026, 11, 26, 10);
      final completedAt = DateTime(2026, 11, 26, 10, 5);
      final playData = _playData();

      final attempt = await completeAttempt(
        practiceExamId: 'exam-1',
        startedAt: startedAt,
        completedAt: completedAt,
        playData: playData,
        selectedAnswerOptionIdsByQuestionId: const {
          'question-1': 'answer-1-correct',
          'question-2': 'answer-2-wrong',
        },
      );

      expect(attempt.correctAnswersCount, 1);
      expect(attempt.totalQuestions, 2);
      expect(repository.savedAnswers, hasLength(2));
      expect(
        repository.savedAnswers.first.practiceExamQuestionId,
        'question-1',
      );
      expect(repository.savedAnswers.first.isCorrect, isTrue);
      expect(repository.savedAnswers.last.practiceExamQuestionId, 'question-2');
      expect(repository.savedAnswers.last.isCorrect, isFalse);
    });

    test('rejects an attempt when a question has no answer', () async {
      final repository = _MemoryExamAttemptsRepository();
      final completeAttempt = CompletePracticeExamAttempt(
        examAttemptsRepository: repository,
      );

      await expectLater(
        completeAttempt(
          practiceExamId: 'exam-1',
          startedAt: DateTime(2026, 11, 26, 10),
          completedAt: DateTime(2026, 11, 26, 10, 5),
          playData: _playData(),
          selectedAnswerOptionIdsByQuestionId: const {
            'question-1': 'answer-1-correct',
          },
        ),
        throwsStateError,
      );

      expect(repository.saveCallCount, 0);
    });
  });
}

PracticeExamPlayData _playData() {
  final firstQuestion = _question('question-1');
  final secondQuestion = _question('question-2');

  return PracticeExamPlayData(
    questions: [firstQuestion, secondQuestion],
    answerOptionsByQuestionId: {
      firstQuestion.id: [
        _answer('answer-1-correct', firstQuestion.id, isCorrect: true),
        _answer('answer-1-wrong', firstQuestion.id, isCorrect: false),
      ],
      secondQuestion.id: [
        _answer('answer-2-correct', secondQuestion.id, isCorrect: true),
        _answer('answer-2-wrong', secondQuestion.id, isCorrect: false),
      ],
    },
  );
}

PracticeExamQuestion _question(String id) {
  return PracticeExamQuestion(
    id: id,
    practiceExamId: 'exam-1',
    markdownText: 'Question $id',
    createdAt: DateTime(2026),
  );
}

PracticeExamAnswerOption _answer(
  String id,
  String questionId, {
  required bool isCorrect,
}) {
  return PracticeExamAnswerOption(
    id: id,
    practiceExamQuestionId: questionId,
    isCorrect: isCorrect,
    markdownText: 'Answer $id',
    createdAt: DateTime(2026),
  );
}

class _MemoryExamAttemptsRepository implements ExamAttemptsRepository {
  var saveCallCount = 0;
  List<ExamAttemptAnswerInput> savedAnswers = const [];

  @override
  Future<ExamAttempt> saveCompletedAttempt({
    required String practiceExamId,
    required DateTime startedAt,
    required DateTime completedAt,
    required List<ExamAttemptAnswerInput> answers,
  }) async {
    saveCallCount++;
    savedAnswers = List.unmodifiable(answers);

    return ExamAttempt(
      id: 'attempt-1',
      practiceExamId: practiceExamId,
      startedAt: startedAt,
      completedAt: completedAt,
      correctAnswersCount: answers.where((answer) => answer.isCorrect).length,
      totalQuestions: answers.length,
    );
  }

  @override
  Future<List<ExamAttemptAnswer>> getAnswersByAttemptId(String examAttemptId) {
    throw UnimplementedError();
  }

  @override
  Stream<List<ExamAttemptAnswer>> watchAllAnswers() {
    return const Stream.empty();
  }

  @override
  Future<List<ExamAttempt>> getAttemptsByPracticeExamId(String practiceExamId) {
    throw UnimplementedError();
  }

  @override
  Future<void> removeAttempt(String id) {
    throw UnimplementedError();
  }

  @override
  Future<void> removeAttemptsByPracticeExamId(String practiceExamId) {
    throw UnimplementedError();
  }

  @override
  Stream<List<ExamAttempt>> watchAttemptsByPracticeExamId(
    String practiceExamId,
  ) {
    throw UnimplementedError();
  }
}
