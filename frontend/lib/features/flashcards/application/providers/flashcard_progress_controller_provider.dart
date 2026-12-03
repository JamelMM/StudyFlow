import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/application/controllers/flashcard_progress_controller.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_progress_repository_provider.dart';

final flashcardProgressControllerProvider =
    Provider.family<FlashcardProgressController, String>((ref, flashcardId) {
      final progressRepository = ref.watch(flashcardProgressRepositoryProvider);
      return FlashcardProgressController(
        progressRepository: progressRepository,
        flashcardId: flashcardId,
      );
    });
