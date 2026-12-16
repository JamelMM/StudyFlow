import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcard_progress_repository.dart';
import 'package:tostore/tostore.dart';

class ToStoreFlashcardProgressRepository
    implements FlashcardProgressRepository {
  ToStoreFlashcardProgressRepository({this.database});

  static const _tableName = 'flashcard_progress';
  final ToStore? database;

  ToStore get _db => database ?? StudyFlowDatabase.db;

  FlashcardProgress _mapRow(Map<String, dynamic> row) {
    final lastReviewedAt = row['lastReviewedAt'];

    return FlashcardProgress(
      id: row['id'].toString(),
      flashcardId: row['flashcardId'].toString(),
      repetitions: int.parse(row['repetitions'].toString()),
      intervalDays: int.parse(row['intervalDays'].toString()),
      easeFactor: double.parse(row['easeFactor'].toString()),
      nextReviewAt: DateTime.parse(row['nextReviewAt'].toString()),
      lastReviewedAt: lastReviewedAt == null
          ? null
          : DateTime.parse(lastReviewedAt.toString()),
    );
  }

  @override
  Future<FlashcardProgress?> getProgressByFlashcardId(
    String flashcardId,
  ) async {
    final result = await _db.query(_tableName);

    if (result.hasErrors) {
      throw Exception('Could not read flashcard progress: ${result.message}');
    }

    final rows = result.data
        .where((row) => row['flashcardId'].toString() == flashcardId)
        .toList();

    return rows.isEmpty ? null : _mapRow(rows.first);
  }

  @override
  Stream<FlashcardProgress?> watchProgressByFlashcardId(String flashcardId) {
    return _db.query(_tableName).watch().map((rows) {
      final matchingRows = rows
          .where((row) => row['flashcardId'].toString() == flashcardId)
          .toList();

      return matchingRows.isEmpty ? null : _mapRow(matchingRows.first);
    });
  }

  @override
  Stream<List<FlashcardProgress>> watchAllProgress() {
    return _db.query(_tableName).watch().map((rows) {
      return rows.map(_mapRow).toList();
    });
  }

  @override
  Future<FlashcardProgress> saveProgress({
    required String flashcardId,
    required int repetitions,
    required int intervalDays,
    required double easeFactor,
    required DateTime nextReviewAt,
    DateTime? lastReviewedAt,
  }) async {
    final existing = await getProgressByFlashcardId(flashcardId);
    final data = {
      'flashcardId': flashcardId,
      'repetitions': repetitions,
      'intervalDays': intervalDays,
      'easeFactor': easeFactor,
      'nextReviewAt': nextReviewAt.toIso8601String(),
      'lastReviewedAt': lastReviewedAt?.toIso8601String(),
    };

    if (existing == null) {
      final result = await _insertProgress(data);

      if (result.hasErrors) {
        throw Exception(
          'Could not create flashcard progress: ${result.message}',
        );
      }

      return FlashcardProgress(
        id: result.firstPrimaryKey.toString(),
        flashcardId: flashcardId,
        repetitions: repetitions,
        intervalDays: intervalDays,
        easeFactor: easeFactor,
        nextReviewAt: nextReviewAt,
        lastReviewedAt: lastReviewedAt,
      );
    }

    final result = await _db
        .update(_tableName, data)
        .where('id', '=', existing.id);

    if (result.hasErrors) {
      throw Exception('Could not update flashcard progress: ${result.message}');
    }

    return FlashcardProgress(
      id: existing.id,
      flashcardId: flashcardId,
      repetitions: repetitions,
      intervalDays: intervalDays,
      easeFactor: easeFactor,
      nextReviewAt: nextReviewAt,
      lastReviewedAt: lastReviewedAt,
    );
  }

  Future<DbResult> _insertProgress(Map<String, dynamic> data) async {
    var result = await _db.insert(_tableName, data);
    for (var attempt = 1; attempt < 3; attempt++) {
      if (!result.hasErrors ||
          !result.statuses.any(
            (status) =>
                status.message.contains('Failed to generate primary key'),
          )) {
        break;
      }

      // ToStore may need time to initialize the generator on a first insert.
      await Future<void>.delayed(Duration(milliseconds: 120 * attempt));
      result = await _db.insert(_tableName, data);
    }
    return result;
  }

  @override
  Future<void> removeProgressByFlashcardId(String flashcardId) async {
    final result = await _db
        .delete(_tableName)
        .where('flashcardId', '=', flashcardId);

    if (result.hasErrors) {
      throw Exception('Could not delete flashcard progress: ${result.message}');
    }
  }
}
