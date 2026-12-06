import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/flashcards/application/services/flashcard_scheduling_service.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_rating.dart';

void main() {
  const service = FlashcardSchedulingService();
  final reviewedAt = DateTime(2026, 12, 5, 12);

  group('FlashcardSchedulingService', () {
    test('schedules Again in ten minutes and resets repetitions', () {
      final result = service.calculate(
        currentProgress: _existingProgress(),
        rating: FlashcardRating.again,
        reviewedAt: reviewedAt,
      );

      expect(result.repetitions, 0);
      expect(result.intervalDays, 0);
      expect(result.easeFactor, closeTo(2.3, 0.0001));
      expect(result.nextReviewAt, reviewedAt.add(const Duration(minutes: 10)));
      expect(result.lastReviewedAt, reviewedAt);
    });

    test('schedules Hard sooner without changing ease', () {
      final result = service.calculate(
        currentProgress: _existingProgress(),
        rating: FlashcardRating.hard,
        reviewedAt: reviewedAt,
      );

      expect(result.repetitions, 3);
      expect(result.intervalDays, 2);
      expect(result.easeFactor, 2.5);
      expect(result.nextReviewAt, reviewedAt.add(const Duration(days: 2)));
    });

    test('schedules Good using the current ease factor', () {
      final result = service.calculate(
        currentProgress: _existingProgress(),
        rating: FlashcardRating.good,
        reviewedAt: reviewedAt,
      );

      expect(result.repetitions, 3);
      expect(result.intervalDays, 8);
      expect(result.easeFactor, 2.5);
      expect(result.nextReviewAt, reviewedAt.add(const Duration(days: 8)));
    });

    test('schedules Easy using the increased ease factor', () {
      final result = service.calculate(
        currentProgress: _existingProgress(intervalDays: 30),
        rating: FlashcardRating.easy,
        reviewedAt: reviewedAt,
      );

      expect(result.repetitions, 3);
      expect(result.intervalDays, 80);
      expect(result.easeFactor, closeTo(2.65, 0.0001));
      expect(result.nextReviewAt, reviewedAt.add(const Duration(days: 80)));
    });

    test('uses deterministic initial intervals for new cards', () {
      final good = service.calculate(
        currentProgress: null,
        rating: FlashcardRating.good,
        reviewedAt: reviewedAt,
      );
      final easy = service.calculate(
        currentProgress: null,
        rating: FlashcardRating.easy,
        reviewedAt: reviewedAt,
      );

      expect(good.intervalDays, 1);
      expect(good.easeFactor, 2.5);
      expect(easy.intervalDays, 4);
      expect(easy.easeFactor, closeTo(2.65, 0.0001));
    });

    test('does not reduce ease below the minimum', () {
      final result = service.calculate(
        currentProgress: _existingProgress(easeFactor: 1.3),
        rating: FlashcardRating.again,
        reviewedAt: reviewedAt,
      );

      expect(result.easeFactor, 1.3);
    });
  });
}

FlashcardProgress _existingProgress({
  double easeFactor = 2.5,
  int intervalDays = 3,
}) {
  return FlashcardProgress(
    id: 'progress-1',
    flashcardId: 'flashcard-1',
    repetitions: 2,
    intervalDays: intervalDays,
    easeFactor: easeFactor,
    nextReviewAt: DateTime(2026, 12, 5),
    lastReviewedAt: DateTime(2026, 12, 2),
  );
}
