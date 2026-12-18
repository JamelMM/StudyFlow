import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/application/providers/exam_sections_repository_provider.dart';
import 'package:frontend/features/exam/domain/models/exam_section.dart';
import 'package:frontend/features/exam/domain/repositories/exam_sections_repository.dart';
import 'package:frontend/features/seed_import/application/import_study_seed.dart';
import 'package:frontend/features/seed_import/application/import_study_seed_provider.dart';
import 'package:frontend/features/seed_import/application/seed_import_progress.dart';
import 'package:frontend/features/seed_import/application/starter_content_provider.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';
import 'package:frontend/features/seed_import/application/study_seed_parser.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';
import 'package:frontend/features/study_content/application/providers/subjects_repository_provider.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/features/study_content/domain/repositories/subjects_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SharedPreferences preferences;
  late _Subjects subjects;
  late _ExamSections sections;
  late _Importer importer;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
    subjects = _Subjects();
    sections = _ExamSections();
    importer = _Importer();
  });

  Future<void> start() async {
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        subjectsRepositoryProvider.overrideWithValue(subjects),
        examSectionsRepositoryProvider.overrideWithValue(sections),
        importStudySeedProvider.overrideWithValue(importer),
      ],
    );
    try {
      await container.read(starterContentProvider.future);
    } finally {
      container.dispose();
    }
  }

  test(
    'imports valid bundled notes, cards, quizzes and exams only once',
    () async {
      await start();
      await start();

      final seed = importer.seeds.single;
      expect(const StudySeedValidation().validate(seed), isNull);
      final topics = seed.subjects.expand((subject) => subject.topics);
      expect(
        topics
            .expand((topic) => topic.subtopics)
            .expand((subtopic) => subtopic.studyNotes),
        hasLength(654),
      );
      expect(topics.where((topic) => topic.quiz != null), hasLength(56));
      expect(
        topics
            .expand((topic) => topic.subtopics)
            .expand((subtopic) => subtopic.flashcards),
        hasLength(1249),
      );
      expect(
        seed.examSections.expand((section) => section.practiceExams),
        hasLength(12),
      );
    },
  );

  test('leaves existing subjects alone even if removed later', () async {
    subjects.items = [
      Subject(id: '1', name: 'My notes', createdAt: DateTime(2026)),
    ];
    await start();
    subjects.items = [];
    await start();
    expect(importer.seeds, isEmpty);
  });

  test('leaves an existing exam-only library alone', () async {
    sections.items = [
      ExamSection(id: '1', name: 'AP1', createdAt: DateTime(2026)),
    ];
    await start();
    expect(importer.seeds, isEmpty);
  });

  test('retries on the next launch after a failed import', () async {
    importer.shouldFail = true;
    await expectLater(start(), throwsStateError);
    importer.shouldFail = false;
    await start();
    expect(importer.seeds, hasLength(1));
  });
}

class _Subjects extends Fake implements SubjectsRepository {
  List<Subject> items = [];

  @override
  Future<List<Subject>> getSubjects() async => items;
}

class _ExamSections extends Fake implements ExamSectionsRepository {
  List<ExamSection> items = [];

  @override
  Future<List<ExamSection>> getExamSections() async => items;
}

class _Importer extends Fake implements ImportStudySeed {
  var shouldFail = false;
  final seeds = <StudySeed>[];

  @override
  Future<SeedImportResult> call(
    String jsonText, {
    void Function(SeedImportProgress progress)? onProgress,
  }) async {
    if (shouldFail) throw StateError('Import failed');
    seeds.add(const StudySeedParser().parse(jsonText));
    return const SeedImportResult(createdItems: 1, skippedItems: 0);
  }
}
