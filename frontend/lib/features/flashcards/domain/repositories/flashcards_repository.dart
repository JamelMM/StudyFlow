import 'package:frontend/features/flashcards/domain/models/flashcard.dart';

abstract class FlashcardsRepository {
  Future<List<Flashcard>> getFlashcardsBySubtopicId(String subtopicId);

  Stream<List<Flashcard>> watchFlashcardsBySubtopicId(String subtopicId);

  Stream<List<Flashcard>> watchFlashcardsByTopicId(String topicId);

  Stream<List<Flashcard>> watchAllFlashcards();

  Future<Flashcard> addFlashcard({
    required String subtopicId,
    required String frontMarkdown,
    required String backMarkdown,
  });

  Future<void> updateFlashcard({
    required String id,
    required String subtopicId,
    required String frontMarkdown,
    required String backMarkdown,
  });

  Future<void> removeFlashcard(String id);
}
