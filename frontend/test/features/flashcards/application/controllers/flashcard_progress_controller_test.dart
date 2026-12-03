import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/flashcards/application/controllers/flashcard_progress_controller.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcard_progress_repository.dart';

void main() {
  group('FlashcardProgressController', () {
    test('saves progress for the selected flashcard', () async {
      final repository = _FakeFlashcardProgressRepository();
      final controller = FlashcardProgressController(
        progressRepository: repository,
        flashcardId: 'flashcard-1',
      );
      final nextReviewAt = DateTime(2026, 12, 4);
      final lastReviewedAt = DateTime(2026, 12, 3);

      await controller.saveProgress(
        repetitions: 2,
        intervalDays: 3,
        easeFactor: 2.5,
        nextReviewAt: nextReviewAt,
        lastReviewedAt: lastReviewedAt,
      );

      expect(repository.receivedFlashcardId, 'flashcard-1');
      expect(repository.receivedRepetitions, 2);
      expect(repository.receivedIntervalDays, 3);
      expect(repository.receivedEaseFactor, 2.5);
      expect(repository.receivedNextReviewAt, nextReviewAt);
      expect(repository.receivedLastReviewedAt, lastReviewedAt);
    });

    test('resets progress for the selected flashcard', () async {
      final repository = _FakeFlashcardProgressRepository();
      final controller = FlashcardProgressController(
        progressRepository: repository,
        flashcardId: 'flashcard-1',
      );

      await controller.resetProgress();

      expect(repository.removedFlashcardId, 'flashcard-1');
    });
  });
}

class _FakeFlashcardProgressRepository extends Fake
    implements FlashcardProgressRepository {
  String? receivedFlashcardId;
  int? receivedRepetitions;
  int? receivedIntervalDays;
  double? receivedEaseFactor;
  DateTime? receivedNextReviewAt;
  DateTime? receivedLastReviewedAt;
  String? removedFlashcardId;

  @override
  Future<FlashcardProgress> saveProgress({
    required String flashcardId,
    required int repetitions,
    required int intervalDays,
    required double easeFactor,
    required DateTime nextReviewAt,
    DateTime? lastReviewedAt,
  }) async {
    receivedFlashcardId = flashcardId;
    receivedRepetitions = repetitions;
    receivedIntervalDays = intervalDays;
    receivedEaseFactor = easeFactor;
    receivedNextReviewAt = nextReviewAt;
    receivedLastReviewedAt = lastReviewedAt;

    return FlashcardProgress(
      id: 'progress-1',
      flashcardId: flashcardId,
      repetitions: repetitions,
      intervalDays: intervalDays,
      easeFactor: easeFactor,
      nextReviewAt: nextReviewAt,
      lastReviewedAt: lastReviewedAt,
    );
  }

  @override
  Future<void> removeProgressByFlashcardId(String flashcardId) async {
    removedFlashcardId = flashcardId;
  }
}
