import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/flashcards/application/controllers/flashcards_controller.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcards_repository.dart';

void main() {
  group('FlashcardsController', () {
    test('adds a flashcard to the selected subtopic', () async {
      // Arrange
      final repository = _FakeFlashcardsRepository();

      final controller = FlashcardsController(
        flashcardsRepository: repository,
        subtopicId: 'subtopic-1',
      );

      // Act
      await controller.addFlashcard(
        frontMarkdown: 'What is encapsulation?',
        backMarkdown: 'Protecting state behind a public interface.',
      );

      // Assert
      expect(repository.receivedSubtopicId, 'subtopic-1');
      expect(repository.receivedFrontMarkdown, 'What is encapsulation?');
      expect(
        repository.receivedBackMarkdown,
        'Protecting state behind a public interface.',
      );
    });

    test(
      'update a flashcard to the selected frontMarkdown and backMarkdown',
      () async {
        // Arrange
        final repository = _FakeFlashcardsRepository();

        final controller = FlashcardsController(
          flashcardsRepository: repository,
          subtopicId: 'subtopic-1',
        );

        // Act
        await controller.updateFlashcard(
          id: 'flashcard-1',
          frontMarkdown: 'What means OOP?',
          backMarkdown: 'Object Oriented Programming',
        );

        // Assert
        expect(repository.updatedId, 'flashcard-1');
        expect(repository.updatedSubtopicId, 'subtopic-1');
        expect(repository.updatedFrontMarkdown, 'What means OOP?');
        expect(repository.updatedBackMarkdown, 'Object Oriented Programming');
      },
    );

    test('removes the selected flashcard', () async {
      final repository = _FakeFlashcardsRepository();
      final controller = FlashcardsController(
        flashcardsRepository: repository,
        subtopicId: 'subtopic-1',
      );

      await controller.removeFlashcard('flashcard-1');

      expect(repository.removedId, 'flashcard-1');
    });
  });
}

class _FakeFlashcardsRepository extends Fake implements FlashcardsRepository {
  String? receivedSubtopicId;
  String? receivedFrontMarkdown;
  String? receivedBackMarkdown;
  String? updatedId;
  String? updatedSubtopicId;
  String? updatedFrontMarkdown;
  String? updatedBackMarkdown;
  String? removedId;

  @override
  Future<Flashcard> addFlashcard({
    required String subtopicId,
    required String frontMarkdown,
    required String backMarkdown,
  }) async {
    receivedSubtopicId = subtopicId;
    receivedFrontMarkdown = frontMarkdown;
    receivedBackMarkdown = backMarkdown;

    return Flashcard(
      id: 'flashcard-1',
      subtopicId: subtopicId,
      frontMarkdown: frontMarkdown,
      backMarkdown: backMarkdown,
      createdAt: DateTime(2026, 12, 3),
    );
  }

  @override
  Future<void> updateFlashcard({
    required String id,
    required String subtopicId,
    required String frontMarkdown,
    required String backMarkdown,
  }) async {
    updatedId = id;
    updatedSubtopicId = subtopicId;
    updatedFrontMarkdown = frontMarkdown;
    updatedBackMarkdown = backMarkdown;
  }

  @override
  Future<void> removeFlashcard(String id) async {
    removedId = id;
  }
}
