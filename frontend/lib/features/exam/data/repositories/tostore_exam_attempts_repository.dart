import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer_input.dart';
import 'package:frontend/features/exam/domain/repositories/exam_attempts_repository.dart';

class ToStoreExamAttemptsRepository implements ExamAttemptsRepository {
  static const _attemptsTable = 'exam_attempts';
  static const _answersTable = 'exam_attempt_answers';

  ExamAttempt _mapAttemptRow(Map<String, dynamic> row) {
    return ExamAttempt(
      id: row['id'].toString(),
      practiceExamId: row['practiceExamId'].toString(),
      startedAt: DateTime.parse(row['startedAt'].toString()),
      completedAt: DateTime.parse(row['completedAt'].toString()),
      correctAnswersCount: int.parse(row['correctAnswersCount'].toString()),
      totalQuestions: int.parse(row['totalQuestions'].toString()),
    );
  }

  ExamAttemptAnswer _mapAnswerRow(Map<String, dynamic> row) {
    return ExamAttemptAnswer(
      id: row['id'].toString(),
      examAttemptId: row['examAttemptId'].toString(),
      practiceExamQuestionId: row['practiceExamQuestionId'].toString(),
      selectedAnswerOptionId: row['selectedAnswerOptionId'].toString(),
      isCorrect:
          row['isCorrect'] == true || row['isCorrect'].toString() == 'true',
    );
  }

  @override
  Future<List<ExamAttempt>> getAttemptsByPracticeExamId(
    String practiceExamId,
  ) async {
    final result = await StudyFlowDatabase.db.query(_attemptsTable);

    return result.data
        .where((row) => row['practiceExamId'].toString() == practiceExamId)
        .map(_mapAttemptRow)
        .toList();
  }

  @override
  Stream<List<ExamAttempt>> watchAttemptsByPracticeExamId(
    String practiceExamId,
  ) {
    return StudyFlowDatabase.db.query(_attemptsTable).watch().map((rows) {
      final attempts = rows
          .where((row) => row['practiceExamId'].toString() == practiceExamId)
          .map(_mapAttemptRow)
          .toList();

      attempts.sort((a, b) => b.completedAt.compareTo(a.completedAt));

      return attempts;
    });
  }

  @override
  Future<List<ExamAttemptAnswer>> getAnswersByAttemptId(
    String examAttemptId,
  ) async {
    final result = await StudyFlowDatabase.db.query(_answersTable);

    return result.data
        .where((row) => row['examAttemptId'].toString() == examAttemptId)
        .map(_mapAnswerRow)
        .toList();
  }

  @override
  Future<void> removeAttempt(String id) async {
    final result = await StudyFlowDatabase.db
        .delete(_attemptsTable)
        .where('id', '=', id);

    if (result.hasErrors) {
      throw Exception('Could not delete exam attempt.');
    }
  }

  @override
  Future<void> removeAttemptsByPracticeExamId(String practiceExamId) async {
    final result = await StudyFlowDatabase.db
        .delete(_attemptsTable)
        .where('practiceExamId', '=', practiceExamId);

    if (result.hasErrors) {
      throw Exception('Could not delete exam attempts.');
    }
  }

  @override
  Future<ExamAttempt> saveCompletedAttempt({
    required String practiceExamId,
    required DateTime startedAt,
    required DateTime completedAt,
    required List<ExamAttemptAnswerInput> answers,
  }) async {
    if (answers.isEmpty) {
      throw ArgumentError('A completed attempt must contain answers.');
    }

    if (completedAt.isBefore(startedAt)) {
      throw ArgumentError(
        'The completion date cannot be before the start date.',
      );
    }

    final correctAnswersCount = answers
        .where((answer) => answer.isCorrect)
        .length;

    final totalQuestions = answers.length;

    ExamAttempt? savedAttempt;

    final transactionResult = await StudyFlowDatabase.db.transaction(() async {
      final attemptResult = await StudyFlowDatabase.db.insert(_attemptsTable, {
        'practiceExamId': practiceExamId,
        'startedAt': startedAt.toIso8601String(),
        'completedAt': completedAt.toIso8601String(),
        'correctAnswersCount': correctAnswersCount,
        'totalQuestions': totalQuestions,
      });

      if (attemptResult.hasErrors) {
        throw Exception('Could not create exam attempt.');
      }

      final attemptId = attemptResult.firstPrimaryKey.toString();

      final answersResult = await StudyFlowDatabase.db.batchInsert(
        _answersTable,
        answers.map((answer) {
          return {
            'examAttemptId': attemptId,
            'practiceExamQuestionId': answer.practiceExamQuestionId,
            'selectedAnswerOptionId': answer.selectedAnswerOptionId,
            'isCorrect': answer.isCorrect,
          };
        }).toList(),
        allowPartialErrors: false,
      );

      if (answersResult.hasErrors) {
        throw Exception('Could not save exam attempt answers.');
      }

      savedAttempt = ExamAttempt(
        id: attemptId,
        practiceExamId: practiceExamId,
        startedAt: startedAt,
        completedAt: completedAt,
        correctAnswersCount: correctAnswersCount,
        totalQuestions: totalQuestions,
      );
    });

    if (transactionResult.hasErrors || savedAttempt == null) {
      throw Exception('Could not save completed exam attempt.');
    }

    return savedAttempt!;
  }
}
