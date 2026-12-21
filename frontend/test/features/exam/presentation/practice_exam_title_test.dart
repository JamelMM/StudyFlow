import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/application/providers/practice_exams_stream_provider.dart';
import 'package:frontend/features/exam/domain/models/exam_section.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exams_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  testWidgets('exam type, number and AP2 part fit on a narrow phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final names = {
      'AP1 01 FIAE': 'AP1 Prüfungssimulation 01',
      'AP2 02 · PB1 FIAE':
          'AP2 Prüfungssimulation 02 · PB1 Planen eines Produkts',
      'AP2 02 · PB2 FIAE': 'AP2 Prüfungssimulation 02 · PB2 Entwicklung',
      'WiSo 15 FIAE': 'WiSo Prüfungssimulation 15 · Westhill Digital GmbH',
      'My exam': 'My exam',
    };
    final date = DateTime(2026);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          practiceExamsStreamProvider('section').overrideWith(
            (ref) => Stream.value([
              for (final entry in names.entries)
                PracticeExam(
                  id: entry.key,
                  examSectionId: 'section',
                  name: entry.value,
                  passingPercentage: 50,
                  createdAt: date,
                ),
            ]),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('de'),
          home: PracticeExamsScreen(
            examSection: ExamSection(
              id: 'section',
              name: 'FIAE',
              createdAt: date,
            ),
            onAddExamPressed: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    for (final entry in names.entries) {
      final label = find.text(entry.key);
      expect(label.hitTestable(), findsOneWidget);
      expect(
        tester.renderObject<RenderParagraph>(label).didExceedMaxLines,
        isFalse,
      );
      if (entry.key != entry.value) {
        expect(find.byTooltip(entry.value), findsOneWidget);
      }
    }
    expect(tester.takeException(), isNull);
  });
}
