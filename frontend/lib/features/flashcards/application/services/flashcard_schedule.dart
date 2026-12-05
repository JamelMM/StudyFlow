class FlashcardSchedule {
  const FlashcardSchedule({
    required this.repetitions,
    required this.intervalDays,
    required this.easeFactor,
    required this.nextReviewAt,
    required this.lastReviewedAt,
  });

  final int repetitions;
  final int intervalDays;
  final double easeFactor;
  final DateTime nextReviewAt;
  final DateTime lastReviewedAt;
}
