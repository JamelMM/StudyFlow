import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/flashcards/data/repositories/tostore_flashcards_repository.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcards_repository.dart';

final flashcardsRepositoryProvider = Provider<FlashcardsRepository>(
  (ref) => ToStoreFlashcardsRepository(),
);
