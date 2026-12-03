import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_repository_provider.dart';

final flashcardsStreamProvider = StreamProvider.autoDispose
    .family<List<Flashcard>, String>((ref, subtopicId) {
      final flashcardRepository = ref.watch(flashcardsRepositoryProvider);
      return flashcardRepository.watchFlashcardsBySubtopicId(subtopicId);
    });
