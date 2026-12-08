import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/application/providers/subtopics_repository_provider.dart';

final subtopicByIdProvider = StreamProvider.autoDispose
    .family<Subtopic?, String>((ref, subtopicId) {
      final subtopicsRepository = ref.watch(subtopicsRepositoryProvider);

      return subtopicsRepository.watchSubtopicById(subtopicId);
    });
