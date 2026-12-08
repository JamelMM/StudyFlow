import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/domain/services/daily_study_notes_rotation_service.dart';

void main() {
  group('DailyStudyNotesRotationService', () {
    const service = DailyStudyNotesRotationService();

    test('returns no notes when the input is empty', () {
      final result = service.selectNotesForDate(
        notes: [],
        date: DateTime(2026, 12, 8),
      );

      expect(result, isEmpty);
    });

    test('returns no notes when notesPerDay is not positive', () {
      final result = service.selectNotesForDate(
        notes: [_createNote('note-1')],
        date: DateTime(2026, 12, 8),
        notesPerDay: 0,
      );

      expect(result, isEmpty);
    });

    test('returns the requested number of notes', () {
      final notes = List.generate(5, (index) => _createNote('note-$index'));

      final result = service.selectNotesForDate(
        notes: notes,
        date: DateTime(2026, 12, 8),
        notesPerDay: 2,
      );

      expect(result, hasLength(2));
    });

    test(
      'returns all available notes when there are fewer than notesPerDay',
      () {
        final notes = [_createNote('note-1'), _createNote('note-2')];

        final result = service.selectNotesForDate(
          notes: notes,
          date: DateTime(2026, 12, 8),
          notesPerDay: 3,
        );

        expect(result, hasLength(2));
        expect(
          result.map((note) => note.id).toSet(),
          equals({'note-1', 'note-2'}),
        );
      },
    );

    test('returns the same notes throughout the same day', () {
      final notes = List.generate(5, (index) => _createNote('note-$index'));

      final morningResult = service.selectNotesForDate(
        notes: notes,
        date: DateTime(2026, 12, 8, 8),
      );

      final eveningResult = service.selectNotesForDate(
        notes: notes,
        date: DateTime(2026, 12, 8, 20),
      );

      expect(
        morningResult.map((note) => note.id),
        equals(eveningResult.map((note) => note.id)),
      );
    });

    test('does not depend on the input order', () {
      final notes = List.generate(5, (index) => _createNote('note-$index'));

      final firstResult = service.selectNotesForDate(
        notes: notes,
        date: DateTime(2026, 12, 8),
      );

      final reversedResult = service.selectNotesForDate(
        notes: notes.reversed.toList(),
        date: DateTime(2026, 12, 8),
      );

      expect(
        firstResult.map((note) => note.id),
        equals(reversedResult.map((note) => note.id)),
      );
    });

    test('shows every note once before completing a cycle', () {
      final notes = List.generate(5, (index) => _createNote('note-$index'));

      final firstDay = service.selectNotesForDate(
        notes: notes,
        date: DateTime(2020, 1, 1),
        notesPerDay: 2,
      );

      final secondDay = service.selectNotesForDate(
        notes: notes,
        date: DateTime(2020, 1, 2),
        notesPerDay: 2,
      );

      final thirdDay = service.selectNotesForDate(
        notes: notes,
        date: DateTime(2020, 1, 3),
        notesPerDay: 2,
      );

      final completeCycle = [...firstDay, ...secondDay, ...thirdDay];

      expect(firstDay, hasLength(2));
      expect(secondDay, hasLength(2));
      expect(thirdDay, hasLength(1));

      expect(completeCycle, hasLength(5));
      expect(
        completeCycle.map((note) => note.id).toSet(),
        equals(notes.map((note) => note.id).toSet()),
      );
    });

    test('does not modify the original list', () {
      final notes = [
        _createNote('note-3'),
        _createNote('note-1'),
        _createNote('note-2'),
      ];

      final originalOrder = notes.map((note) => note.id).toList();

      service.selectNotesForDate(notes: notes, date: DateTime(2026, 12, 8));

      expect(notes.map((note) => note.id), equals(originalOrder));
    });
  });
}

StudyNote _createNote(String id) {
  return StudyNote(
    id: id,
    subtopicId: 'subtopic-1',
    name: 'Note $id',
    markdownText: 'Content for $id',
    createdAt: DateTime(2026, 1, 1),
  );
}
