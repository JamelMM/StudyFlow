import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/seed_import/application/seed_import_transaction.dart';

class ToStoreSeedImportTransaction extends SeedImportTransaction {
  const ToStoreSeedImportTransaction();

  @override
  bool get handlesRollback => true;

  @override
  Future<void> run(Future<void> Function() action) async {
    final result = await StudyFlowDatabase.db.transaction(
      action,
      rollbackOnError: true,
    );

    if (result.hasErrors) {
      throw Exception(
        'Seed import transaction failed: '
        '${result.statuses.map((status) => status.message).join(', ')}',
      );
    }
  }
}
