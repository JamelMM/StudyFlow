import 'package:frontend/features/flashcards/application/services/flashcard_scheduling_service.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_rating.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcard_progress_repository.dart';

class FlashcardProgressController {
  const FlashcardProgressController({
    required this.progressRepository,
    required this.flashcardId,
    this.schedulingService = const FlashcardSchedulingService(),
  });

  final FlashcardProgressRepository progressRepository;
  final String flashcardId;
  final FlashcardSchedulingService schedulingService;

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

  Future<void> rateFlashcard({
    required FlashcardRating rating,
    required DateTime reviewedAt,
  }) async {
    final currentProgress = await progressRepository.getProgressByFlashcardId(
      flashcardId,
    );
    final schedule = schedulingService.calculate(
      currentProgress: currentProgress,
      rating: rating,
      reviewedAt: reviewedAt,
    );

    await progressRepository.saveProgress(
      flashcardId: flashcardId,
      repetitions: schedule.repetitions,
      intervalDays: schedule.intervalDays,
      easeFactor: schedule.easeFactor,
      nextReviewAt: schedule.nextReviewAt,
      lastReviewedAt: schedule.lastReviewedAt,
    );
  }
}
