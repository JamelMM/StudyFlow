import 'package:frontend/core/assessment/assessment_issue.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/quiz/application/providers/answer_options_repository_provider.dart';
import 'package:frontend/features/quiz/domain/repositories/answer_options_repository.dart';

final answerOptionsControllerProvider =
    Provider.family<AnswerOptionsController, String>((ref, questionId) {
      final answerOptionsRepository = ref.watch(
        answerOptionsRepositoryProvider,
      );

      return AnswerOptionsController(
        answerOptionsRepository: answerOptionsRepository,
        questionId: questionId,
      );
    });

class AnswerOptionsController {
  const AnswerOptionsController({
    required this.answerOptionsRepository,
    required this.questionId,
  });

  final AnswerOptionsRepository answerOptionsRepository;
  final String questionId;

  Future<AssessmentIssue?> addAnswerOption({
    required String markdownText,
    required bool isCorrect,
  }) async {
    final existingAnswers = await answerOptionsRepository
        .getAnswerOptionsByQuestionId(questionId);

    if (existingAnswers.length >= 4) {
      return AssessmentIssue.maximumQuizAnswers;
    }

    final alreadyHasCorrectAnswer = existingAnswers.any(
      (answer) => answer.isCorrect,
    );

    if (isCorrect && alreadyHasCorrectAnswer) {
      return AssessmentIssue.onlyOneCorrectAnswer;
    }

    await answerOptionsRepository.addAnswerOption(
      questionId: questionId,
      markdownText: markdownText,
      isCorrect: isCorrect,
    );

    return null;
  }

  Future<void> removeAnswerOption(String id) async {
    await answerOptionsRepository.removeAnswerOption(id);
  }

  Future<AssessmentIssue?> updateAnswerOption({
    required String id,
    required String markdownText,
    required bool isCorrect,
  }) async {
    final existingAnswers = await answerOptionsRepository
        .getAnswerOptionsByQuestionId(questionId);

    final alreadyHasAnotherCorrectAnswer = existingAnswers.any(
      (answer) => answer.id != id && answer.isCorrect,
    );

    if (isCorrect && alreadyHasAnotherCorrectAnswer) {
      return AssessmentIssue.onlyOneCorrectAnswer;
    }

    await answerOptionsRepository.updateAnswerOption(
      id: id,
      markdownText: markdownText,
      isCorrect: isCorrect,
    );

    return null;
  }
}
