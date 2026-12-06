import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';

class FlashcardReviewQueueService {
  const FlashcardReviewQueueService();

  List<Flashcard> buildReviewQueue({
    required List<Flashcard> flashcards,
    required List<FlashcardProgress> progressEntries,
    required DateTime now,
  }) {
    final progressByFlashcardId = {
      for (final progress in progressEntries) progress.flashcardId: progress,
    };

    final reviewQueue = <Flashcard>[];

    for (final flashcard in flashcards) {
      final progress = progressByFlashcardId[flashcard.id];

      if (progress == null) {
        reviewQueue.add(flashcard);
        continue;
      }

      if (progress.nextReviewAt.isBefore(now) ||
          progress.nextReviewAt.isAtSameMomentAs(now)) {
        reviewQueue.add(flashcard);
      }
    }

    reviewQueue.sort((a, b) {
      final progressA = progressByFlashcardId[a.id];
      final progressB = progressByFlashcardId[b.id];

      if (progressA == null && progressB == null) {
        return 0;
      }

      if (progressA == null) {
        return 1;
      }

      if (progressB == null) {
        return -1;
      }

      return progressA.nextReviewAt.compareTo(progressB.nextReviewAt);
    });

    return reviewQueue;
  }
}
