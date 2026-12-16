import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/flashcards/application/services/flashcard_review_queue_service.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';

void main() {
  const service = FlashcardReviewQueueService();
  final now = DateTime(2026, 12, 6, 12);

  group('FlashcardReviewQueueService', () {
    test('excludes a flashcard without progress', () {
      final flashcard = _flashcard('new-card');

      final result = service.buildReviewQueue(
        flashcards: [flashcard],
        progressEntries: const [],
        now: now,
      );

      expect(result, isEmpty);
    });

    test('excludes progress that has no recorded review', () {
      final flashcard = _flashcard('not-started');
      final result = service.buildReviewQueue(
        flashcards: [flashcard],
        progressEntries: [
          FlashcardProgress(
            id: 'initial-progress',
            flashcardId: flashcard.id,
            repetitions: 0,
            intervalDays: 0,
            easeFactor: 2.5,
            nextReviewAt: now,
            lastReviewedAt: null,
          ),
        ],
        now: now,
      );

      expect(result, isEmpty);
    });

    test('includes overdue and currently due flashcards', () {
      final overdue = _flashcard('overdue');
      final dueNow = _flashcard('due-now');

      final result = service.buildReviewQueue(
        flashcards: [overdue, dueNow],
        progressEntries: [
          _progress(
            flashcardId: overdue.id,
            nextReviewAt: now.subtract(const Duration(days: 1)),
          ),
          _progress(flashcardId: dueNow.id, nextReviewAt: now),
        ],
        now: now,
      );

      expect(result, [overdue, dueNow]);
    });

    test('excludes a flashcard whose review is in the future', () {
      final flashcard = _flashcard('future-card');

      final result = service.buildReviewQueue(
        flashcards: [flashcard],
        progressEntries: [
          _progress(
            flashcardId: flashcard.id,
            nextReviewAt: now.add(const Duration(days: 1)),
          ),
        ],
        now: now,
      );

      expect(result, isEmpty);
    });

    test('orders overdue reviews from oldest to newest', () {
      final newestReview = _flashcard('newest-review');
      final oldestReview = _flashcard('oldest-review');

      final result = service.buildReviewQueue(
        flashcards: [newestReview, oldestReview],
        progressEntries: [
          _progress(
            flashcardId: newestReview.id,
            nextReviewAt: now.subtract(const Duration(hours: 1)),
          ),
          _progress(
            flashcardId: oldestReview.id,
            nextReviewAt: now.subtract(const Duration(days: 3)),
          ),
        ],
        now: now,
      );

      expect(result, [oldestReview, newestReview]);
    });

    test('keeps new cards out of the queue after a large import', () {
      final scheduledCard = _flashcard('scheduled-card');

      final result = service.buildReviewQueue(
        flashcards: [
          for (var index = 0; index < 1000; index++) _flashcard('new-$index'),
          scheduledCard,
        ],
        progressEntries: [
          _progress(
            flashcardId: scheduledCard.id,
            nextReviewAt: now.subtract(const Duration(hours: 1)),
          ),
        ],
        now: now,
      );

      expect(result, [scheduledCard]);
    });
  });
}

Flashcard _flashcard(String id) {
  return Flashcard(
    id: id,
    subtopicId: 'subtopic-1',
    frontMarkdown: 'Front of $id',
    backMarkdown: 'Back of $id',
    createdAt: DateTime(2026, 12, 1),
  );
}

FlashcardProgress _progress({
  required String flashcardId,
  required DateTime nextReviewAt,
}) {
  return FlashcardProgress(
    id: 'progress-$flashcardId',
    flashcardId: flashcardId,
    repetitions: 2,
    intervalDays: 3,
    easeFactor: 2.5,
    nextReviewAt: nextReviewAt,
    lastReviewedAt: DateTime(2026, 12, 3),
  );
}
