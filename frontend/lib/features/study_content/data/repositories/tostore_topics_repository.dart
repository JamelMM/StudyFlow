import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/study_content/domain/repositories/topics_repository.dart';

class ToStoreTopicsRepository implements TopicsRepository {
  static const _tableName = 'topics';

  Topic _mapRow(Map<String, dynamic> row) {
    return Topic(
      id: row['id'].toString(),
      subjectId: row['subjectId'].toString(),
      name: row['name'].toString(),
      createdAt: DateTime.parse(row['createdAt'].toString()),
    );
  }

  @override
  Future<Topic> addTopic({
    required String subjectId,
    required String name,
  }) async {
    final createdAt = DateTime.now();

    final result = await StudyFlowDatabase.db.insert(_tableName, {
      'subjectId': subjectId,
      'name': name,
      'createdAt': createdAt.toIso8601String(),
    });

    if (result.hasErrors) {
      throw Exception('Could not create topic.');
    }

    final generatedId = result.firstPrimaryKey.toString();

    return Topic(
      id: generatedId,
      subjectId: subjectId,
      name: name,
      createdAt: createdAt,
    );
  }

  @override
  Future<List<Topic>> getTopicsBySubjectId(String subjectId) async {
    final result = await StudyFlowDatabase.db.query(_tableName);

    return result.data
        .where((row) => row['subjectId'].toString() == subjectId)
        .map(_mapRow)
        .toList();
  }

  @override
  Stream<List<Topic>> watchTopicsBySubjectId(String subjectId) {
    return StudyFlowDatabase.db.query(_tableName).watch().map((rows) {
      return rows
          .where((row) => row['subjectId'].toString() == subjectId)
          .map(_mapRow)
          .toList();
    });
  }

  @override
  Future<void> removeTopic(String id) async {
    final result = await StudyFlowDatabase.db
        .delete(_tableName)
        .where('id', '=', id);

    if (result.hasErrors) {
      throw Exception('Could not delete topic.');
    }
  }

  @override
  Future<void> updateTopic({required String id, required String name}) async {
    final updatedAt = DateTime.now();

    final result = await StudyFlowDatabase.db
        .update(_tableName, {
          'name': name,
          'updatedAt': updatedAt.toIso8601String(),
        })
        .where('id', '=', id);

    if (result.hasErrors) {
      throw Exception('Could not update topic.');
    }
  }

  @override
  Stream<Topic?> watchTopicById(String topicId) {
    return StudyFlowDatabase.db.query(_tableName).watch().map((rows) {
      for (final row in rows) {
        if (row['id'].toString() == topicId) {
          return _mapRow(row);
        }
      }

      return null;
    });
  }

  @override
  Stream<List<Topic>> watchAllTopics() {
    return StudyFlowDatabase.db.query(_tableName).watch().map((rows) {
      return rows.map(_mapRow).toList();
    });
  }
}
