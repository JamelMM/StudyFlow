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

    final dueCards = <(Flashcard, DateTime)>[];

    for (final flashcard in flashcards) {
      final progress = progressByFlashcardId[flashcard.id];

      if (progress != null &&
          progress.lastReviewedAt != null &&
          !progress.nextReviewAt.isAfter(now)) {
        dueCards.add((flashcard, progress.nextReviewAt));
      }
    }

    dueCards.sort((a, b) => a.$2.compareTo(b.$2));
    return [for (final (flashcard, _) in dueCards) flashcard];
  }
}
