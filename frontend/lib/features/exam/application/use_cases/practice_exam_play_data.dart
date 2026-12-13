import 'package:frontend/features/exam/domain/models/practice_exam_answer_option.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';

class PracticeExamPlayData {
  const PracticeExamPlayData({
    required this.questions,
    required this.answerOptionsByQuestionId,
  });

  final List<PracticeExamQuestion> questions;
  final Map<String, List<PracticeExamAnswerOption>> answerOptionsByQuestionId;

  Set<String> missedSubtopicIds(Map<String, String> selectedAnswerIds) {
    final missed = <String>{};
    for (final question in questions) {
      final subtopicId = question.subtopicId;
      final selectedId = selectedAnswerIds[question.id];
      if (subtopicId == null || selectedId == null) continue;

      final options = answerOptionsByQuestionId[question.id] ?? const [];
      if (options.any(
        (option) => option.id == selectedId && !option.isCorrect,
      )) {
        missed.add(subtopicId);
      }
    }
    return missed;
  }
}
