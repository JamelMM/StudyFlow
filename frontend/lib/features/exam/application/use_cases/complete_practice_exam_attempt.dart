import 'package:frontend/features/exam/application/use_cases/practice_exam_play_data.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt.dart';
import 'package:frontend/features/exam/domain/models/exam_attempt_answer_input.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_answer_option.dart';
import 'package:frontend/features/exam/domain/repositories/exam_attempts_repository.dart';

class CompletePracticeExamAttempt {
  const CompletePracticeExamAttempt({required this.examAttemptsRepository});

  final ExamAttemptsRepository examAttemptsRepository;

  Future<ExamAttempt> call({
    required String practiceExamId,
    required DateTime startedAt,
    required DateTime completedAt,
    required PracticeExamPlayData playData,
    required Map<String, String> selectedAnswerOptionIdsByQuestionId,
  }) async {
    final answers = <ExamAttemptAnswerInput>[];

    for (final question in playData.questions) {
      final selectedAnswerOptionId =
          selectedAnswerOptionIdsByQuestionId[question.id];

      if (selectedAnswerOptionId == null) {
        throw StateError('Every question must be answered.');
      }

      final answerOptions =
          playData.answerOptionsByQuestionId[question.id] ?? const [];
      PracticeExamAnswerOption? selectedAnswerOption;

      for (final answerOption in answerOptions) {
        if (answerOption.id == selectedAnswerOptionId) {
          selectedAnswerOption = answerOption;
          break;
        }
      }

      if (selectedAnswerOption == null) {
        throw StateError('The selected answer option does not exist.');
      }

      answers.add(
        ExamAttemptAnswerInput(
          practiceExamQuestionId: question.id,
          selectedAnswerOptionId: selectedAnswerOption.id,
          isCorrect: selectedAnswerOption.isCorrect,
        ),
      );
    }

    return examAttemptsRepository.saveCompletedAttempt(
      practiceExamId: practiceExamId,
      startedAt: startedAt,
      completedAt: completedAt,
      answers: answers,
    );
  }
}
