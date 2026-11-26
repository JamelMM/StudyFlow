import 'package:frontend/features/exam/domain/models/exam_attempt.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';

class PracticeExamAttemptSummary {
  const PracticeExamAttemptSummary({
    required this.attempt,
    required this.practiceExam,
  });

  final ExamAttempt attempt;
  final PracticeExam practiceExam;
}
