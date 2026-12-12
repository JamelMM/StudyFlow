import 'package:frontend/features/exam/domain/models/practice_exam.dart';

class SelectDailyPracticeExam {
  const SelectDailyPracticeExam();

  PracticeExam? call({
    required List<PracticeExam> practiceExams,
    required DateTime date,
  }) {
    if (practiceExams.isEmpty) {
      return null;
    }

    final orderedExams = [...practiceExams]
      ..sort((a, b) => a.id.compareTo(b.id));
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final elapsedDays = normalizedDate.difference(DateTime(2020, 1, 1)).inDays;
    final index = elapsedDays % orderedExams.length;

    return orderedExams[index];
  }
}
