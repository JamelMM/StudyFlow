import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/providers/study_notes_repository_provider.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';

final allStudyNotesStreamProvider = StreamProvider.autoDispose<List<StudyNote>>(
  (ref) {
    return ref.watch(studyNotesRepositoryProvider).watchAllStudyNotes();
  },
);
