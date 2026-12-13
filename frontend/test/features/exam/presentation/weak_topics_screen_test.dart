import 'package:frontend/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/application/providers/weakness_overview_provider.dart';
import 'package:frontend/features/exam/application/services/weakness_report.dart';
import 'package:frontend/features/exam/application/use_cases/weakness_overview.dart';
import 'package:frontend/features/exam/presentation/screens/weak_topics_screen.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

void main() {
  for (final size in [const Size(360, 640), const Size(1200, 800)]) {
    testWidgets('renders weakness results at ${size.width.toInt()} px', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            weaknessOverviewProvider.overrideWithValue(AsyncData(_overview())),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: WeakTopicsScreen(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Performance overview'), findsOneWidget);
      expect(find.text('Needs attention'), findsWidgets);
      expect(find.text('Object-oriented programming'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

WeaknessOverview _overview() {
  final createdAt = DateTime(2026);

  return WeaknessOverview(
    report: const WeaknessReport(
      topics: [
        TopicPerformance(
          topicId: 'topic-1',
          correctAnswersCount: 1,
          totalAnswers: 4,
          status: LearningStatus.weak,
        ),
      ],
      subtopics: [
        SubtopicPerformance(
          subtopicId: 'subtopic-1',
          topicId: 'topic-1',
          correctAnswersCount: 1,
          totalAnswers: 4,
          status: LearningStatus.weak,
        ),
      ],
      unclassifiedAnswersCount: 0,
    ),
    topics: [
      Topic(
        id: 'topic-1',
        subjectId: 'subject-1',
        name: 'Object-oriented programming',
        createdAt: createdAt,
      ),
    ],
    subtopics: [
      Subtopic(
        id: 'subtopic-1',
        topicId: 'topic-1',
        name: 'Polymorphism',
        createdAt: createdAt,
      ),
    ],
  );
}
