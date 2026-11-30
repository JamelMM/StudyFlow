import 'package:frontend/features/seed_import/application/study_seed.dart';

abstract class SeedImportBatchWriter {
  const SeedImportBatchWriter();

  Future<List<String>> addStudyNotes({
    required String subtopicId,
    required List<SeedStudyNote> notes,
  });

  Future<List<String>> addQuizAnswers({
    required String questionId,
    required List<SeedAnswerOption> answers,
  });

  Future<List<String>> addExamTips({
    required String examSectionId,
    required List<SeedExamTip> tips,
  });

  Future<List<String>> addPracticeExamAnswers({
    required String practiceExamQuestionId,
    required List<SeedAnswerOption> answers,
  });
}
