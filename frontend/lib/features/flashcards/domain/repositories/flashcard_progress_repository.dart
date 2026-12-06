import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';

abstract class FlashcardProgressRepository {
  Future<FlashcardProgress?> getProgressByFlashcardId(String flashcardId);

  Stream<FlashcardProgress?> watchProgressByFlashcardId(String flashcardId);

  Stream<List<FlashcardProgress>> watchAllProgress();

  Future<FlashcardProgress> saveProgress({
    required String flashcardId,
    required int repetitions,
    required int intervalDays,
    required double easeFactor,
    required DateTime nextReviewAt,
    DateTime? lastReviewedAt,
  });

  Future<void> removeProgressByFlashcardId(String flashcardId);
}
