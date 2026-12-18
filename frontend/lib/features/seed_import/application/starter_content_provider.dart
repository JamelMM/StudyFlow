import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/providers/exam_sections_repository_provider.dart';
import 'package:frontend/features/seed_import/application/import_study_seed_provider.dart';
import 'package:frontend/features/seed_import/application/seed_import_progress.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';
import 'package:frontend/features/study_content/application/providers/subjects_repository_provider.dart';

const _starterContentHandledKey = 'starter_content_handled';
const _starterAsset = 'assets/content/starter_seed.json';

final starterContentProgressProvider = Provider((ref) {
  final progress = ValueNotifier<SeedImportProgress?>(null);
  ref.onDispose(progress.dispose);
  return progress;
});

final starterContentProvider = FutureProvider<void>((ref) async {
  final preferences = ref.read(sharedPreferencesProvider);
  if (preferences.getBool(_starterContentHandledKey) == true) return;

  final subjects = await ref.read(subjectsRepositoryProvider).getSubjects();
  if (subjects.isEmpty) {
    final sections = await ref
        .read(examSectionsRepositoryProvider)
        .getExamSections();
    if (sections.isEmpty) {
      final progress = ref.read(starterContentProgressProvider);
      progress.value = const SeedImportProgress(
        processedItems: 0,
        totalItems: 0,
        step: SeedImportStep.validating,
      );
      final json = await rootBundle.loadString(_starterAsset);
      await ref.read(importStudySeedProvider)(
        json,
        onProgress: (next) => progress.value = next,
      );
    }
  }

  // Remember both a successful import and a decision to leave existing data alone.
  await preferences.setBool(_starterContentHandledKey, true);
}, retry: (_, _) => null);
