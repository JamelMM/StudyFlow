import 'package:frontend/features/study_content/domain/models/topic.dart';

abstract class TopicsRepository {
  Future<List<Topic>> getTopicsBySubjectId(String subjectId);

  Stream<List<Topic>> watchTopicsBySubjectId(String subjectId);

  Future<Topic> addTopic({required String subjectId, required String name});

  Future<void> removeTopic(String id);

  Future<void> updateTopic({required String id, required String name});

  Stream<Topic?> watchTopicById(String topicId);

  Stream<List<Topic>> watchAllTopics();
}
