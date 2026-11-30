import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/seed_import/application/seed_import_batch_writer.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';
import 'package:tostore/tostore.dart';

class ToStoreSeedImportBatchWriter implements SeedImportBatchWriter {
  const ToStoreSeedImportBatchWriter();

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

  Future<List<String>> _insert(
    String tableName,
    List<Map<String, dynamic>> rows,
  ) async {
    if (rows.isEmpty) {
      return const [];
    }

    final result = await StudyFlowDatabase.db.batchInsert(
      tableName,
      rows,
      allowPartialErrors: false,
    );

    if (result.hasErrors) {
      final insertedIds = result.statuses
          .map((status) => status.primaryKey)
          .whereType<String>()
          .toList();
      for (final id in insertedIds.reversed) {
        await StudyFlowDatabase.db.delete(tableName).where('id', '=', id);
      }
      throw Exception(
        'Could not batch import $tableName: ${_formatStatuses(result)}',
      );
    }

    return result.statuses
        .map((status) => status.primaryKey)
        .whereType<String>()
        .toList();
  }

  String _formatStatuses(DbResult result) {
    return result.statuses.map((status) => status.message).join(', ');
  }
}
