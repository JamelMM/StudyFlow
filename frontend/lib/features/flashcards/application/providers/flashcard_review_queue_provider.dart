import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcard_progress_stream_provider.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcards_stream_provider.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_review_clock_provider.dart';
import 'package:frontend/features/flashcards/application/services/flashcard_review_queue_service.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';

final flashcardReviewQueueProvider =
    Provider.autoDispose<AsyncValue<List<Flashcard>>>((ref) {
      final flashcards = ref.watch(allFlashcardsStreamProvider);
      final progressEntries = ref.watch(allFlashcardProgressStreamProvider);
      final now = ref.watch(flashcardReviewClockProvider);

      return flashcards.when(
        data: (cards) {
          return progressEntries.when(
            data: (progress) {
              return now.when(
                data: (currentTime) {
                  return AsyncData(
                    const FlashcardReviewQueueService().buildReviewQueue(
                      flashcards: cards,
                      progressEntries: progress,
                      now: currentTime,
                    ),
                  );
                },
                error: AsyncError.new,
                loading: AsyncLoading.new,
              );
            },
            error: AsyncError.new,
            loading: AsyncLoading.new,
          );
        },
        error: AsyncError.new,
        loading: AsyncLoading.new,
      );
    });
