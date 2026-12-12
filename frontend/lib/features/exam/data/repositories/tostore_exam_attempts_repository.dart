import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer_input.dart';
import 'package:frontend/features/exam/domain/repositories/exam_attempts_repository.dart';
import 'package:tostore/tostore.dart';

class ToStoreExamAttemptsRepository implements ExamAttemptsRepository {
  ToStoreExamAttemptsRepository({this.database});

  static const _attemptsTable = 'exam_attempts';
  static const _answersTable = 'exam_attempt_answers';
  final ToStore? database;

  ToStore get _db => database ?? StudyFlowDatabase.db;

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
    final result = await _db.query(_attemptsTable);

    return result.data
        .where((row) => row['practiceExamId'].toString() == practiceExamId)
        .map(_mapAttemptRow)
        .toList();
  }

  @override
  Stream<List<ExamAttempt>> watchAttemptsByPracticeExamId(
    String practiceExamId,
  ) {
    return _db.query(_attemptsTable).watch().map((rows) {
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
    final result = await _db.query(_answersTable);

    return result.data
        .where((row) => row['examAttemptId'].toString() == examAttemptId)
        .map(_mapAnswerRow)
        .toList();
  }

  @override
  Stream<List<ExamAttemptAnswer>> watchAllAnswers() {
    return _db
        .query(_answersTable)
        .watch()
        .map((rows) => rows.map(_mapAnswerRow).toList());
  }

  @override
  Future<void> removeAttempt(String id) async {
    final result = await _db.delete(_attemptsTable).where('id', '=', id);

    if (result.hasErrors) {
      throw Exception('Could not delete exam attempt.');
    }
  }

  @override
  Future<void> removeAttemptsByPracticeExamId(String practiceExamId) async {
    final result = await _db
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

    Object? lastError;

    for (var attemptNumber = 0; attemptNumber < 3; attemptNumber++) {
      final attemptResult = await _db.insert(_attemptsTable, {
        'practiceExamId': practiceExamId,
        'startedAt': startedAt.toIso8601String(),
        'completedAt': completedAt.toIso8601String(),
        'correctAnswersCount': correctAnswersCount,
        'totalQuestions': totalQuestions,
      });

      if (attemptResult.hasErrors) {
        lastError = Exception(
          'Could not create exam attempt: '
          '${_formatStatuses(attemptResult.statuses)}',
        );
        await _waitBeforeRetry(attemptNumber);
        continue;
      }

      final attemptId = attemptResult.firstPrimaryKey.toString();
      await _db.flush();

      final answersResult = await _db.batchInsert(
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

      if (!answersResult.hasErrors) {
        return ExamAttempt(
          id: attemptId,
          practiceExamId: practiceExamId,
          startedAt: startedAt,
          completedAt: completedAt,
          correctAnswersCount: correctAnswersCount,
          totalQuestions: totalQuestions,
        );
      }

      final cleanupResult = await _db
          .delete(_attemptsTable)
          .where('id', '=', attemptId);

      if (cleanupResult.hasErrors) {
        throw Exception(
          'Could not remove an incomplete exam attempt: '
          '${_formatStatuses(cleanupResult.statuses)}',
        );
      }

      lastError = Exception(
        'Could not save completed exam attempt: '
        '${_formatStatuses(answersResult.statuses)}',
      );
      await _waitBeforeRetry(attemptNumber);
    }

    throw lastError!;
  }

  Future<void> _waitBeforeRetry(int attemptNumber) async {
    if (attemptNumber < 2) {
      await Future<void>.delayed(const Duration(milliseconds: 25));
    }
  }

  String _formatStatuses(List<ResultStatus> statuses) {
    return statuses
        .map((status) => '[${status.codeKey}] ${status.message}')
        .join(', ');
  }
}
