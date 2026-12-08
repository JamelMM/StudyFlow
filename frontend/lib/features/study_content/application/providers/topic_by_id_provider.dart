import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/providers/topics_repository_provider.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

final topicByIdProvider = StreamProvider.autoDispose.family<Topic?, String>((
  ref,
  topicId,
) {
  final topicsRepository = ref.watch(topicsRepositoryProvider);

  return topicsRepository.watchTopicById(topicId);
});
