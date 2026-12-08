import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_repository_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';

final topicFlashcardsStreamProvider = StreamProvider.autoDispose
    .family<List<Flashcard>, String>((ref, topicId) {
      final repository = ref.watch(flashcardsRepositoryProvider);
      return repository.watchFlashcardsByTopicId(topicId);
    });
