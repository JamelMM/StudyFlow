import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/providers/subtopics_repository_provider.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';

final allSubtopicsStreamProvider = StreamProvider<List<Subtopic>>((ref) {
  final repository = ref.watch(subtopicsRepositoryProvider);

  return repository.watchAllSubtopics();
});
