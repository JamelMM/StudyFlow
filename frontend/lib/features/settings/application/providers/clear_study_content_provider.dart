import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/core/database/studyflow_schemas.dart';
import 'package:frontend/features/study_content/application/providers/pending_study_review_provider.dart';
import 'package:tostore/tostore.dart';

final clearStudyContentProvider = Provider<Future<void> Function()>((ref) {
  return () async {
    final pendingReviews = ref.read(pendingStudyReviewProvider.notifier);
    await clearStudyContentTables(StudyFlowDatabase.db);
    await pendingReviews.clear();
  };
});

Future<void> clearStudyContentTables(ToStore db) async {
  // Clear child tables first to preserve foreign-key constraints.
  for (final table in studyFlowSchemas.reversed) {
    final result = await db.clear(table.name);
    if (result.hasErrors) {
      throw StateError('Could not clear ${table.name}');
    }
  }
  await db.flush();
}
