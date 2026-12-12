import 'package:frontend/features/exam/application/services/weakness_report.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

class WeaknessOverview {
  const WeaknessOverview({
    required this.report,
    required this.topics,
    required this.subtopics,
  });

  final WeaknessReport report;
  final List<Topic> topics;
  final List<Subtopic> subtopics;

  Topic? topicById(String id) {
    for (final topic in topics) {
      if (topic.id == id) {
        return topic;
      }
    }

    return null;
  }

  Subtopic? subtopicById(String id) {
    for (final subtopic in subtopics) {
      if (subtopic.id == id) {
        return subtopic;
      }
    }

    return null;
  }
}
