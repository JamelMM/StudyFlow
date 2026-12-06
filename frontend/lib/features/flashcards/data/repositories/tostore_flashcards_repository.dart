import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcards_repository.dart';
import 'package:tostore/tostore.dart';

class ToStoreFlashcardsRepository implements FlashcardsRepository {
  ToStoreFlashcardsRepository({this.database});

  static const _tableName = 'flashcards';
  final ToStore? database;

  ToStore get _db => database ?? StudyFlowDatabase.db;

  Flashcard _mapRow(Map<String, dynamic> row) {
    final updatedAt = row['updatedAt'];

    return Flashcard(
      id: row['id'].toString(),
      subtopicId: row['subtopicId'].toString(),
      frontMarkdown: row['frontMarkdown'].toString(),
      backMarkdown: row['backMarkdown'].toString(),
      createdAt: DateTime.parse(row['createdAt'].toString()),
      updatedAt: updatedAt == null
          ? null
          : DateTime.parse(updatedAt.toString()),
    );
  }

  @override
  Future<Flashcard> addFlashcard({
    required String subtopicId,
    required String frontMarkdown,
    required String backMarkdown,
  }) async {
    final createdAt = DateTime.now();
    final result = await _db.insert(_tableName, {
      'subtopicId': subtopicId,
      'frontMarkdown': frontMarkdown,
      'backMarkdown': backMarkdown,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': null,
    });

    if (result.hasErrors) {
      throw Exception('Could not create flashcard.');
    }

    return Flashcard(
      id: result.firstPrimaryKey.toString(),
      subtopicId: subtopicId,
      frontMarkdown: frontMarkdown,
      backMarkdown: backMarkdown,
      createdAt: createdAt,
    );
  }

  @override
  Future<List<Flashcard>> getFlashcardsBySubtopicId(String subtopicId) async {
    final result = await _db.query(_tableName);

    return result.data
        .where((row) => row['subtopicId'].toString() == subtopicId)
        .map(_mapRow)
        .toList();
  }

  @override
  Stream<List<Flashcard>> watchFlashcardsBySubtopicId(String subtopicId) {
    return _db.query(_tableName).watch().map((rows) {
      return rows
          .where((row) => row['subtopicId'].toString() == subtopicId)
          .map(_mapRow)
          .toList();
    });
  }

  @override
  Stream<List<Flashcard>> watchAllFlashcards() {
    return _db.query(_tableName).watch().map((rows) {
      return rows.map(_mapRow).toList();
    });
  }

  @override
  Future<void> updateFlashcard({
    required String id,
    required String subtopicId,
    required String frontMarkdown,
    required String backMarkdown,
  }) async {
    final result = await _db
        .update(_tableName, {
          'subtopicId': subtopicId,
          'frontMarkdown': frontMarkdown,
          'backMarkdown': backMarkdown,
          'updatedAt': DateTime.now().toIso8601String(),
        })
        .where('id', '=', id);

    if (result.hasErrors) {
      throw Exception('Could not update flashcard.');
    }
  }

  @override
  Future<void> removeFlashcard(String id) async {
    final result = await _db.delete(_tableName).where('id', '=', id);

    if (result.hasErrors) {
      throw Exception('Could not delete flashcard.');
    }
  }
}
