import 'package:frontend/features/flashcards/domain/repositories/flashcard_progress_repository.dart';

class FlashcardProgressController {
  const FlashcardProgressController({
    required this.progressRepository,
    required this.flashcardId,
  });

  final FlashcardProgressRepository progressRepository;
  final String flashcardId;

  Future<void> saveProgress({
    required int repetitions,
    required int intervalDays,
    required double easeFactor,
    required DateTime nextReviewAt,
    DateTime? lastReviewedAt,
  }) async {
    await progressRepository.saveProgress(
      flashcardId: flashcardId,
      repetitions: repetitions,
      intervalDays: intervalDays,
      easeFactor: easeFactor,
      nextReviewAt: nextReviewAt,
      lastReviewedAt: lastReviewedAt,
    );
  }

  Future<void> resetProgress() {
    return progressRepository.removeProgressByFlashcardId(flashcardId);
  }
}
