import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_repository_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';

final allFlashcardsStreamProvider = StreamProvider.autoDispose<List<Flashcard>>(
  (ref) {
    final flashcardsRepository = ref.watch(flashcardsRepositoryProvider);
    return flashcardsRepository.watchAllFlashcards();
  },
);
