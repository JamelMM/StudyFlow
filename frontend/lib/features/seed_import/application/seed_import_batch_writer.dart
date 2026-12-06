import 'package:frontend/features/seed_import/application/study_seed.dart';

class SeedQuizQuestionBatchItem {
  const SeedQuizQuestionBatchItem({
    required this.question,
    required this.subtopicId,
  });

  final SeedQuestion question;
  final String subtopicId;
}

class SeedPracticeExamQuestionBatchItem {
  const SeedPracticeExamQuestionBatchItem({
    required this.question,
    required this.subtopicId,
  });

  final SeedPracticeExamQuestion question;
  final String? subtopicId;
}

abstract class SeedImportBatchWriter {
  const SeedImportBatchWriter();

  Future<List<String>> addStudyNotes({
    required String subtopicId,
    required List<SeedStudyNote> notes,
  });

  Future<List<String>> addFlashcards({
    required String subtopicId,
    required List<SeedFlashcard> flashcards,
  });

  Future<List<String>> addQuizQuestions({
    required String quizId,
    required List<SeedQuizQuestionBatchItem> questions,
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

  Future<List<String>> addPracticeExamQuestions({
    required String practiceExamId,
    required List<SeedPracticeExamQuestionBatchItem> questions,
  });

  Future<List<String>> addSubtopics({
    required String topicId,
    required List<SeedSubtopic> subtopics,
  });
}
