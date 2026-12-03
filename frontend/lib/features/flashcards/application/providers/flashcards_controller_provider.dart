import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_repository_provider.dart';
import 'package:frontend/features/flashcards/application/controllers/flashcards_controller.dart';

final flashcardsControllerProvider =
    Provider.family<FlashcardsController, String>((ref, subtopicId) {
      final flashcardsRepository = ref.watch(flashcardsRepositoryProvider);

      return FlashcardsController(
        flashcardsRepository: flashcardsRepository,
        subtopicId: subtopicId,
      );
    });
