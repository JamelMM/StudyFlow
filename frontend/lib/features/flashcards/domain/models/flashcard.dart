class Flashcard {
  const Flashcard({
    required this.id,
    required this.subtopicId,
    required this.frontMarkdown,
    required this.backMarkdown,
    required this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String subtopicId;
  final String frontMarkdown;
  final String backMarkdown;
  final DateTime createdAt;
  final DateTime? updatedAt;
}
