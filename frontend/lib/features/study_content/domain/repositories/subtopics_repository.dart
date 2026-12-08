import 'package:frontend/features/study_content/domain/models/subtopic.dart';

abstract class SubtopicsRepository {
  Future<List<Subtopic>> getSubtopicsByTopicId(String topicId);

  Stream<List<Subtopic>> watchSubtopicsByTopicId(String topicId);

  Stream<Subtopic?> watchSubtopicById(String id);

  Future<Subtopic> addSubtopic({required String topicId, required String name});

  Future<void> removeSubtopic(String id);

  Future<void> updateSubtopic({required String id, required String name});

  Stream<List<Subtopic>> watchAllSubtopics();
}
