import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/database/studyflow_schemas.dart';
import 'package:frontend/features/exam/data/repositories/tostore_exam_attempts_repository.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer_input.dart';
import 'package:tostore/tostore.dart';

void main() {
  late ToStore database;
  late ToStoreExamAttemptsRepository repository;
  late String practiceExamId;
  late String questionId;
  late String correctOptionId;

  setUp(() async {
    database = await ToStore.memory();
    final schemaResult = await database.createTables(studyFlowSchemas);

    if (schemaResult.hasErrors) {
      fail('Could not create test schemas: ${schemaResult.statuses}');
    }

    repository = ToStoreExamAttemptsRepository(database: database);
    final createdAt = DateTime(2026).toIso8601String();
    final sectionResult = await _insertWithRetry(database, 'exam_sections', {
      'name': 'AP1',
      'createdAt': createdAt,
    });
    final sectionId = sectionResult.firstPrimaryKey.toString();
    final examResult = await _insertWithRetry(database, 'practice_exams', {
      'examSectionId': sectionId,
      'name': 'Mini AP1',
      'passingPercentage': 50,
      'createdAt': createdAt,
      'durationMinutes': null,
      'updatedAt': null,
    });
    practiceExamId = examResult.firstPrimaryKey.toString();
    final questionResult = await _insertWithRetry(
      database,
      'practice_exam_questions',
      {
        'practiceExamId': practiceExamId,
        'subtopicId': null,
        'markdownText': 'Question',
        'createdAt': createdAt,
        'updatedAt': null,
        'explanationMarkdown': 'Explanation',
      },
    );
    questionId = questionResult.firstPrimaryKey.toString();
    final optionResult = await _insertWithRetry(
      database,
      'practice_exam_answer_options',
      {
        'practiceExamQuestionId': questionId,
        'markdownText': 'Correct answer',
        'createdAt': createdAt,
        'updatedAt': null,
        'isCorrect': true,
      },
    );
    correctOptionId = optionResult.firstPrimaryKey.toString();
  });

  tearDown(() async {
    await database.close();
  });

  test('saves an attempt and all its answers', () async {
    final attempt = await repository.saveCompletedAttempt(
      practiceExamId: practiceExamId,
      startedAt: DateTime(2026, 11, 27, 10),
      completedAt: DateTime(2026, 11, 27, 10, 5),
      answers: [
        ExamAttemptAnswerInput(
          practiceExamQuestionId: questionId,
          selectedAnswerOptionId: correctOptionId,
          isCorrect: true,
        ),
      ],
    );

    final attempts = await repository.getAttemptsByPracticeExamId(
      practiceExamId,
    );
    final answers = await repository.getAnswersByAttemptId(attempt.id);

    expect(attempt.correctAnswersCount, 1);
    expect(attempt.totalQuestions, 1);
    expect(attempts, hasLength(1));
    expect(answers, hasLength(1));
    expect(answers.single.selectedAnswerOptionId, correctOptionId);
  });

  test('rolls back the attempt when an answer cannot be saved', () async {
    await expectLater(
      repository.saveCompletedAttempt(
        practiceExamId: practiceExamId,
        startedAt: DateTime(2026, 11, 27, 10),
        completedAt: DateTime(2026, 11, 27, 10, 5),
        answers: [
          ExamAttemptAnswerInput(
            practiceExamQuestionId: questionId,
            selectedAnswerOptionId: 'missing-option',
            isCorrect: false,
          ),
        ],
      ),
      throwsException,
    );

    final attempts = await repository.getAttemptsByPracticeExamId(
      practiceExamId,
    );
    final answersResult = await database.query('exam_attempt_answers');

    expect(attempts, isEmpty);
    expect(answersResult.data, isEmpty);
  });
}

Future<DbResult> _insertWithRetry(
  ToStore database,
  String tableName,
  Map<String, dynamic> values,
) async {
  var result = await database.insert(tableName, values);

  if (result.hasErrors) {
    await Future<void>.delayed(const Duration(milliseconds: 25));
    result = await database.insert(tableName, values);
  }

  if (result.hasErrors) {
    fail('Could not seed $tableName: ${result.statuses}');
  }

  return result;
}
