import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcards_repository.dart';

class FlashcardsController {
  const FlashcardsController({
    required this.flashcardsRepository,
    required this.subtopicId,
  });

  final FlashcardsRepository flashcardsRepository;
  final String subtopicId;

  Future<Flashcard> addFlashcard({
    required String frontMarkdown,
    required String backMarkdown,
  }) {
    return flashcardsRepository.addFlashcard(
      subtopicId: subtopicId,
      frontMarkdown: frontMarkdown,
      backMarkdown: backMarkdown,
    );
  }

  Future<void> updateFlashcard({
    required String id,
    required String frontMarkdown,
    required String backMarkdown,
  }) {
    return flashcardsRepository.updateFlashcard(
      id: id,
      subtopicId: subtopicId,
      frontMarkdown: frontMarkdown,
      backMarkdown: backMarkdown,
    );
  }

  Future<void> removeFlashcard(String id) {
    return flashcardsRepository.removeFlashcard(id);
  }
}
