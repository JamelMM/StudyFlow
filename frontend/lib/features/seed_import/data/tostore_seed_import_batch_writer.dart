import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/seed_import/application/seed_import_batch_writer.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';
import 'package:tostore/tostore.dart';

class ToStoreSeedImportBatchWriter implements SeedImportBatchWriter {
  const ToStoreSeedImportBatchWriter();

  static const _maxBatchSize = 250;
  static const _maxInsertAttempts = 8;

  @override
  Future<List<String>> addFlashcards({
    required String subtopicId,
    required List<SeedFlashcard> flashcards,
  }) async {
    final createdAt = DateTime.now().toIso8601String();
    return _insert('flashcards', [
      for (final flashcard in flashcards)
        {
          'subtopicId': subtopicId,
          'frontMarkdown': flashcard.frontMarkdown,
          'backMarkdown': flashcard.backMarkdown,
          'createdAt': createdAt,
          'updatedAt': null,
        },
    ]);
  }

  @override
  Future<List<String>> addStudyNotes({
    required String subtopicId,
    required List<SeedStudyNote> notes,
  }) async {
    final createdAt = DateTime.now().toIso8601String();
    return _insert('study_notes', [
      for (final note in notes)
        {
          'subtopicId': subtopicId,
          'name': note.name,
          'markdownText': note.markdownText,
          'createdAt': createdAt,
          'updatedAt': null,
        },
    ]);
  }

  @override
  Future<List<String>> addQuizAnswers({
    required String questionId,
    required List<SeedAnswerOption> answers,
  }) async {
    final createdAt = DateTime.now().toIso8601String();
    return _insert('answer_options', [
      for (final answer in answers)
        {
          'questionId': questionId,
          'markdownText': answer.markdownText,
          'isCorrect': answer.isCorrect,
          'createdAt': createdAt,
          'updatedAt': null,
        },
    ]);
  }

  @override
  Future<List<String>> addQuizQuestions({
    required String quizId,
    required List<SeedQuizQuestionBatchItem> questions,
  }) async {
    final createdAt = DateTime.now().toIso8601String();
    return _insert('questions', [
      for (final item in questions)
        {
          'quizId': quizId,
          'subtopicId': item.subtopicId,
          'markdownText': item.question.markdownText,
          'explanationMarkdown': item.question.explanationMarkdown,
          'createdAt': createdAt,
          'updatedAt': null,
        },
    ]);
  }

  @override
  Future<List<String>> addExamTips({
    required String examSectionId,
    required List<SeedExamTip> tips,
  }) async {
    final createdAt = DateTime.now().toIso8601String();
    return _insert('exam_tips', [
      for (final tip in tips)
        {
          'examSectionId': examSectionId,
          'name': tip.name,
          'markdownText': tip.markdownText,
          'createdAt': createdAt,
          'updatedAt': null,
        },
    ]);
  }

  @override
  Future<List<String>> addPracticeExamAnswers({
    required String practiceExamQuestionId,
    required List<SeedAnswerOption> answers,
  }) async {
    final createdAt = DateTime.now().toIso8601String();
    return _insert('practice_exam_answer_options', [
      for (final answer in answers)
        {
          'practiceExamQuestionId': practiceExamQuestionId,
          'markdownText': answer.markdownText,
          'isCorrect': answer.isCorrect,
          'createdAt': createdAt,
          'updatedAt': null,
        },
    ]);
  }

  @override
  Future<List<String>> addPracticeExamQuestions({
    required String practiceExamId,
    required List<SeedPracticeExamQuestionBatchItem> questions,
  }) async {
    final createdAt = DateTime.now().toIso8601String();
    return _insert('practice_exam_questions', [
      for (final item in questions)
        {
          'practiceExamId': practiceExamId,
          'subtopicId': item.subtopicId,
          'markdownText': item.question.markdownText,
          'explanationMarkdown': item.question.explanationMarkdown,
          'createdAt': createdAt,
          'updatedAt': null,
        },
    ]);
  }

  Future<List<String>> _insert(
    String tableName,
    List<Map<String, dynamic>> rows,
  ) async {
    if (rows.isEmpty) {
      return const [];
    }

    final insertedIds = <String>[];
    for (var start = 0; start < rows.length; start += _maxBatchSize) {
      final end = (start + _maxBatchSize).clamp(0, rows.length);
      final result = await _insertChunk(
        tableName,
        rows.sublist(start, end),
      );

      final chunkIds = result.statuses
          .map((status) => status.primaryKey)
          .whereType<String>()
          .toList();
      insertedIds.addAll(chunkIds);

      if (result.hasErrors) {
        for (final id in insertedIds.reversed) {
          await StudyFlowDatabase.db.delete(tableName).where('id', '=', id);
        }
        throw Exception(
          'Could not batch import $tableName: ${_formatStatuses(result)}',
        );
      }
    }

    return insertedIds;
  }

  Future<DbResult> _insertChunk(
    String tableName,
    List<Map<String, dynamic>> rows,
  ) async {
    for (var attempt = 1; attempt <= _maxInsertAttempts; attempt++) {
      try {
        final result = await StudyFlowDatabase.db.batchInsert(
          tableName,
          rows,
          allowPartialErrors: false,
        );

        if (!_isPrimaryKeyGenerationError(result) ||
            attempt == _maxInsertAttempts) {
          return result;
        }
      } catch (error) {
        if (!_isPrimaryKeyGenerationError(error) ||
            attempt == _maxInsertAttempts) {
          rethrow;
        }
      }

      await Future.delayed(Duration(milliseconds: 120 * attempt));
    }

    throw StateError('Batch insert retry loop completed unexpectedly.');
  }

  bool _isPrimaryKeyGenerationError(Object resultOrError) {
    final message = resultOrError is DbResult
        ? _formatStatuses(resultOrError)
        : resultOrError.toString();
    final normalizedMessage = message.toLowerCase();
    return normalizedMessage.contains('failed to generate primary key') ||
        normalizedMessage.contains('failed to generate enough primary keys') ||
        normalizedMessage.contains('unable to generate id');
  }

  String _formatStatuses(DbResult result) {
    return result.statuses.map((status) => status.message).join(', ');
  }

  @override
  Future<List<String>> addSubtopics({
    required String topicId,
    required List<SeedSubtopic> subtopics,
  }) async {
    final createdAt = DateTime.now().toIso8601String();

    return _insert('subtopics', [
      for (final subtopic in subtopics)
        {
          'topicId': topicId,
          'name': subtopic.name,
          'createdAt': createdAt,
          'updatedAt': null,
        },
    ]);
  }
}
