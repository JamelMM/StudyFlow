import 'dart:math' as math;

import 'package:frontend/features/flashcards/application/services/flashcard_schedule.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_rating.dart';

class FlashcardSchedulingService {
  const FlashcardSchedulingService({
    this.initialEaseFactor = 2.5,
    this.minimumEaseFactor = 1.3,
    this.maximumEaseFactor = 3.0,
    this.againDelay = const Duration(minutes: 10),
  }) : assert(initialEaseFactor >= minimumEaseFactor),
       assert(initialEaseFactor <= maximumEaseFactor),
       assert(minimumEaseFactor > 0),
       assert(maximumEaseFactor >= minimumEaseFactor);

  final double initialEaseFactor;
  final double minimumEaseFactor;
  final double maximumEaseFactor;
  final Duration againDelay;

  FlashcardSchedule calculate({
    required FlashcardProgress? currentProgress,
    required FlashcardRating rating,
    required DateTime reviewedAt,
  }) {
    final repetitions = currentProgress?.repetitions ?? 0;
    final intervalDays = currentProgress?.intervalDays ?? 0;
    final easeFactor = currentProgress?.easeFactor ?? initialEaseFactor;
    final easyEaseFactor = _clampEase(easeFactor + 0.15);

    return switch (rating) {
      FlashcardRating.again => FlashcardSchedule(
        repetitions: 0,
        intervalDays: 0,
        easeFactor: _clampEase(easeFactor - 0.2),
        nextReviewAt: reviewedAt.add(againDelay),
        lastReviewedAt: reviewedAt,
      ),
      FlashcardRating.hard => _scheduleInDays(
        repetitions: repetitions + 1,
        intervalDays: math.max(1, (intervalDays * 0.5).round()),
        easeFactor: easeFactor,
        reviewedAt: reviewedAt,
      ),
      FlashcardRating.good => _scheduleInDays(
        repetitions: repetitions + 1,
        intervalDays: _goodInterval(repetitions, intervalDays, easeFactor),
        easeFactor: easeFactor,
        reviewedAt: reviewedAt,
      ),
      FlashcardRating.easy => _scheduleInDays(
        repetitions: repetitions + 1,
        intervalDays: repetitions == 0
            ? 4
            : math.max(4, (intervalDays * easyEaseFactor).round()),
        easeFactor: easyEaseFactor,
        reviewedAt: reviewedAt,
      ),
    };
  }

  FlashcardSchedule _scheduleInDays({
    required int repetitions,
    required int intervalDays,
    required double easeFactor,
    required DateTime reviewedAt,
  }) {
    return FlashcardSchedule(
      repetitions: repetitions,
      intervalDays: intervalDays,
      easeFactor: _clampEase(easeFactor),
      nextReviewAt: reviewedAt.add(Duration(days: intervalDays)),
      lastReviewedAt: reviewedAt,
    );
  }

  int _goodInterval(int repetitions, int intervalDays, double easeFactor) {
    if (repetitions == 0) {
      return 1;
    }

    if (repetitions == 1) {
      return 3;
    }

    return math.max(1, (intervalDays * easeFactor).round());
  }

  double _clampEase(double value) {
    return value.clamp(minimumEaseFactor, maximumEaseFactor).toDouble();
  }
}
