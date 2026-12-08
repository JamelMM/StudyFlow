import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/quiz/application/providers/quizzes_repository_provider.dart';
import 'package:frontend/features/quiz/domain/models/quiz.dart';

final allQuizzesStreamProvider = StreamProvider.autoDispose<List<Quiz>>((ref) {
  final quizzesRepository = ref.watch(quizzesRepositoryProvider);

  return quizzesRepository.watchAllQuizzes();
});
