import 'dart:math';

import 'package:frontend/features/study_content/domain/models/study_note.dart';

class DailyStudyNotesRotationService {
  const DailyStudyNotesRotationService();

  List<StudyNote> selectNotesForDate({
    required List<StudyNote> notes,
    required DateTime date,
    int notesPerDay = 2,
  }) {
    if (notes.isEmpty || notesPerDay <= 0) {
      return [];
    }

    final orderedNotes = [...notes]..sort((a, b) => a.id.compareTo(b.id));

    final normalizedDate = DateTime(date.year, date.month, date.day);

    final anchorDate = DateTime(2020, 1, 1);

    final elapsedDays = normalizedDate.difference(anchorDate).inDays;
    final cycleDays = (orderedNotes.length / notesPerDay).ceil();
    final cycleNumber = elapsedDays ~/ cycleDays;
    final dayInsideCycle = elapsedDays % cycleDays;
    final startIndex = dayInsideCycle * notesPerDay;

    orderedNotes.shuffle(Random(cycleNumber));

    return orderedNotes.skip(startIndex).take(notesPerDay).toList();
  }
}
