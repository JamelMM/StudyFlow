import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_progress_repository_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';

final flashcardProgressStreamProvider = StreamProvider.autoDispose
    .family<FlashcardProgress?, String>((ref, flashcardId) {
      final flashcardProgressRepository = ref.watch(
        flashcardProgressRepositoryProvider,
      );
      return flashcardProgressRepository.watchProgressByFlashcardId(
        flashcardId,
      );
    });
