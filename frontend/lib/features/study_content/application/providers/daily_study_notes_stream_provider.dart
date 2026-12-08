import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/providers/study_notes_repository_provider.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/domain/services/daily_study_notes_rotation_service.dart';

final dailyStudyNotesProvider = StreamProvider<List<StudyNote>>((ref) {
  final studyNotesRepository = ref.watch(studyNotesRepositoryProvider);
  final notesStream = studyNotesRepository.watchAllStudyNotes();

  const rotationService = DailyStudyNotesRotationService();

  return notesStream.map((notes) {
    return rotationService.selectNotesForDate(
      notes: notes,
      date: DateTime.now(),
    );
  });
});
