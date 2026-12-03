import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/data/repositories/tostore_flashcard_progress_repository.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcard_progress_repository.dart';

final flashcardProgressRepositoryProvider =
    Provider<FlashcardProgressRepository>(
      (ref) => ToStoreFlashcardProgressRepository(),
    );
