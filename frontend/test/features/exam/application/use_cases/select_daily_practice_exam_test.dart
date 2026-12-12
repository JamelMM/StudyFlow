import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/application/use_cases/select_daily_practice_exam.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';

void main() {
  const selectDailyPracticeExam = SelectDailyPracticeExam();

  test('returns null when no practice exams are available', () {
    final result = selectDailyPracticeExam(
      practiceExams: const [],
      date: DateTime(2026, 12, 10),
    );

    expect(result, isNull);
  });

  test('selects the same exam regardless of input order', () {
    final exams = [_exam('3'), _exam('1'), _exam('2')];
    final date = DateTime(2026, 12, 10, 18, 30);

    final firstResult = selectDailyPracticeExam(
      practiceExams: exams,
      date: date,
    );
    final secondResult = selectDailyPracticeExam(
      practiceExams: exams.reversed.toList(),
      date: date,
    );

    expect(firstResult?.id, secondResult?.id);
  });

  test('rotates to the next exam on the following day', () {
    final exams = [_exam('1'), _exam('2'), _exam('3')];

    final firstResult = selectDailyPracticeExam(
      practiceExams: exams,
      date: DateTime(2026, 12, 10),
    );
    final secondResult = selectDailyPracticeExam(
      practiceExams: exams,
      date: DateTime(2026, 12, 11),
    );

    expect(firstResult, isNotNull);
    expect(secondResult, isNotNull);
    expect(secondResult!.id, isNot(firstResult!.id));
  });
}

PracticeExam _exam(String id) {
  return PracticeExam(
    id: id,
    examSectionId: 'section-1',
    name: 'Exam $id',
    passingPercentage: 50,
    durationMinutes: 90,
    createdAt: DateTime(2026, 1, 1),
  );
}
