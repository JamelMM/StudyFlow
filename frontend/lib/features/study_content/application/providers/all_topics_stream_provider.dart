import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/providers/topics_repository_provider.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

final allTopicsStreamProvider = StreamProvider<List<Topic>>((ref) {
  final repository = ref.watch(topicsRepositoryProvider);

  return repository.watchAllTopics();
});
