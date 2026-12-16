import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/database/studyflow_schemas.dart';
import 'package:frontend/features/flashcards/data/repositories/tostore_flashcard_progress_repository.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_progress.dart';
import 'package:tostore/tostore.dart';

void main() {
  late ToStore database;

  setUp(() async {
    database = await ToStore.memory();
    final result = await database.createTables(studyFlowSchemas);
    expect(result.hasErrors, isFalse, reason: result.message);
  });

  tearDown(() => database.close());

  test('retries the first save when key generation is not ready', () async {
    final attemptedDatabase = _InsertTestStore(database, [
      DbResult.error(
        type: ResultType.bizValidationFailed,
        message:
            'Data validation failed for table flashcard_progress: Failed to generate primary key',
      ),
      DbResult.success(successKey: 'progress-1'),
    ]);

    final progress = await _save(attemptedDatabase);

    expect(attemptedDatabase.insertions.length, 2);
    expect(attemptedDatabase.insertions[0], attemptedDatabase.insertions[1]);
    expect(progress.id, 'progress-1');
    expect(progress.flashcardId, 'card-1');
  });

  test('does not retry unrelated validation failures', () async {
    final attemptedDatabase = _InsertTestStore(database, [
      DbResult.error(
        type: ResultType.bizValidationFailed,
        message: 'Invalid flashcard progress',
      ),
    ]);

    await expectLater(
      _save(attemptedDatabase),
      throwsA(
        predicate((error) => error.toString().contains('Invalid flashcard')),
      ),
    );
    expect(attemptedDatabase.insertions.length, 1);
  });
}

Future<FlashcardProgress> _save(ToStore database) =>
    ToStoreFlashcardProgressRepository(database: database).saveProgress(
      flashcardId: 'card-1',
      repetitions: 1,
      intervalDays: 1,
      easeFactor: 2.5,
      nextReviewAt: DateTime(2026, 12, 16),
      lastReviewedAt: DateTime(2026, 12, 15),
    );

class _InsertTestStore extends Fake implements ToStore {
  _InsertTestStore(this.database, this.results);

  final ToStore database;
  final List<DbResult> results;
  final insertions = <Map<String, dynamic>>[];

  @override
  query(String tableName) => database.query(tableName);

  @override
  Future<DbResult> insert(String tableName, Map<String, dynamic> data) async {
    expect(tableName, 'flashcard_progress');
    insertions.add(Map.of(data));
    return results[insertions.length - 1];
  }
}
