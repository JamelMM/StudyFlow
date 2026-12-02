class FlashcardProgress {
  const FlashcardProgress({
    required this.id,
    required this.flashcardId,
    required this.repetitions,
    required this.intervalDays,
    required this.easeFactor,
    required this.nextReviewAt,
    this.lastReviewedAt,
  });

  final String id;
  final String flashcardId;
  final int repetitions;
  final int intervalDays;
  final double easeFactor;
  final DateTime nextReviewAt;
  final DateTime? lastReviewedAt;
}
