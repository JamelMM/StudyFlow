import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_progress_repository_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';

final allFlashcardProgressStreamProvider =
    StreamProvider.autoDispose<List<FlashcardProgress>>((ref) {
      final progressRepository = ref.watch(flashcardProgressRepositoryProvider);
      return progressRepository.watchAllProgress();
    });
