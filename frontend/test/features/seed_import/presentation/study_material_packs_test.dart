import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';
import 'package:frontend/features/seed_import/application/study_seed_parser.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';
import 'package:frontend/features/seed_import/presentation/import_seed_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

Future<StudySeed> _loadSeed(String name) async {
  final text = await rootBundle.loadString('assets/content/$name.json');
  return const StudySeedParser().parse(text);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled packs are valid and use the topics from AP1', () async {
    final ap1 = await _loadSeed('starter_seed');
    final wiso = await _loadSeed('wiso_seed');
    final ap2 = await _loadSeed('ap2_seed');

    const validation = StudySeedValidation();
    for (final (seed, name, count) in [
      (ap1, 'AP1', 12),
      (wiso, 'WiSo', 15),
      (ap2, 'AP2', 24),
    ]) {
      expect(validation.validate(seed), isNull, reason: name);
      expect(seed.examSections.single.name, name);
      expect(seed.examSections.single.practiceExams, hasLength(count));
    }

    final ap1Topics = ap1.subjects.expand((subject) => subject.topics);
    final ap1Subtopics = ap1Topics.expand((topic) => topic.subtopics);
    expect(
      ap1Subtopics.expand((subtopic) => subtopic.studyNotes),
      hasLength(670),
    );
    expect(ap1Topics.where((topic) => topic.quiz != null), hasLength(59));
    expect(
      ap1Subtopics.expand((subtopic) => subtopic.flashcards),
      hasLength(1509),
    );

    final topics = {
      for (final subject in ap1.subjects)
        for (final topic in subject.topics)
          for (final subtopic in topic.subtopics)
            (subject.name, topic.name, subtopic.name),
    };
    for (final seed in [ap1, wiso, ap2]) {
      for (final exam in seed.examSections.single.practiceExams) {
        for (final question in exam.questions) {
          final reference = question.subtopicReference;
          if (reference == null) continue;
          expect(
            topics,
            contains((
              reference.subjectName,
              reference.topicName,
              reference.subtopicName,
            )),
            reason: exam.name,
          );
        }
      }
    }
  });

  testWidgets('all three packs fit on a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 560);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          locale: Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ImportSeedScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    final l10n = AppLocalizations.of(
      tester.element(find.byType(ImportSeedScreen)),
    );
    expect(find.text(l10n.importStarterContent).hitTestable(), findsOneWidget);
    expect(find.text(l10n.importWisoExams).hitTestable(), findsOneWidget);
    expect(find.text(l10n.importAp2Exams).hitTestable(), findsOneWidget);
    expect(find.text(l10n.importJsonFile), findsOneWidget);
  });
}
