import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/seed_import/application/seed_import_checkpoint.dart';

class ToStoreSeedImportCheckpoint extends SeedImportCheckpoint {
  const ToStoreSeedImportCheckpoint();

  @override
  Future<void> flush() => StudyFlowDatabase.db.flush();
}
