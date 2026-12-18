import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/seed_export/data/tostore_seed_export_reader.dart';
import 'package:frontend/features/seed_import/application/study_seed_encoder.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';

final exportStudySeedProvider = Provider<Future<String> Function()>((ref) {
  return () async {
    final seed = await ToStoreSeedExportReader(StudyFlowDatabase.db).read();
    final issue = const StudySeedValidation().validate(seed);
    if (issue != null) throw issue;
    return const StudySeedEncoder().encode(seed);
  };
});
