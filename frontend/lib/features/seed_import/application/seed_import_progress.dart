enum SeedImportStep {
  validating,
  subject,
  topic,
  subtopic,
  studyNote,
  flashcard,
  quiz,
  quizQuestion,
  quizAnswer,
  examSection,
  examTip,
  practiceExam,
  practiceExamQuestion,
  practiceExamAnswer,
}

class SeedImportProgress {
  const SeedImportProgress({
    required this.processedItems,
    required this.totalItems,
    required this.step,
    this.itemName,
  });

  final int processedItems;
  final int totalItems;
  final SeedImportStep step;
  final String? itemName;

  double get fraction => totalItems == 0 ? 1 : processedItems / totalItems;
}

class SeedImportResult {
  const SeedImportResult({
    required this.createdItems,
    required this.skippedItems,
  });

  final int createdItems;
  final int skippedItems;
}
