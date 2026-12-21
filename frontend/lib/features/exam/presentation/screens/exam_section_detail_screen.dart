import 'package:flutter/material.dart';
import 'package:frontend/features/exam/presentation/widgets/practice_exam_title.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/controllers/exam_tips_controller.dart';
import 'package:frontend/features/exam/domain/models/exam_section.dart';
import 'package:frontend/features/exam/presentation/screens/exam_tip_form.dart';
import 'package:frontend/features/exam/presentation/screens/exam_attempts_screen.dart';
import 'package:frontend/features/exam/presentation/screens/exam_tips_screen.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/features/exam/application/controllers/practice_exams_controller.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exam_form.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exams_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

class ExamSectionDetailScreen extends ConsumerStatefulWidget {
  const ExamSectionDetailScreen({super.key, required this.examSection});

  final ExamSection examSection;

  @override
  ConsumerState<ExamSectionDetailScreen> createState() =>
      _ExamSectionDetailScreenState();
}

class _ExamSectionDetailScreenState
    extends ConsumerState<ExamSectionDetailScreen> {
  int _selectedPageIndex = 0;

  void _openAddExamTipOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => ExamTipForm(onSubmit: _addExamTip),
    );
  }

  Future<bool> _addExamTip(String name, String markdownText) async {
    try {
      await ref
          .read(examTipsControllerProvider(widget.examSection.id))
          .addExamTip(name: name, markdownText: markdownText);

      if (!mounted) {
        return false;
      }

      _showSnackBar(
        appSuccessSnackBar(AppLocalizations.of(context).tipSuccessfullyCreated),
      );
      return true;
    } catch (_) {
      if (mounted) {
        _showSnackBar(
          appErrorSnackBar(AppLocalizations.of(context).couldNotCreateTip),
        );
      }
      return false;
    }
  }

  void _showSnackBar(SnackBar snackBar) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(snackBar);
  }

  void _openAddPracticeExamOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => PracticeExamForm(onSubmit: _addPracticeExam),
    );
  }

  Future<bool> _addPracticeExam(
    String name,
    int passingPercentage,
    int? durationMinutes,
  ) async {
    try {
      await ref
          .read(practiceExamsControllerProvider(widget.examSection.id))
          .addPracticeExam(
            name: name,
            passingPercentage: passingPercentage,
            durationMinutes: durationMinutes,
          );

      if (!mounted) {
        return false;
      }

      _showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(context).practiceExamSuccessfullyCreated,
        ),
      );

      return true;
    } catch (_) {
      if (mounted) {
        _showSnackBar(
          appErrorSnackBar(
            AppLocalizations.of(context).couldNotCreatePracticeExam,
          ),
        );
      }

      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      ExamTipsScreen(
        examSection: widget.examSection,
        onAddTipPressed: _openAddExamTipOverlay,
      ),
      PracticeExamsScreen(
        examSection: widget.examSection,
        onAddExamPressed: _openAddPracticeExamOverlay,
      ),
      ExamAttemptsScreen(examSection: widget.examSection),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(PracticeExamTitle.sectionLabel(widget.examSection.name)),
        actions: [
          if (_selectedPageIndex == 0)
            IconButton(
              tooltip: AppLocalizations.of(context).addTip,
              onPressed: _openAddExamTipOverlay,
              icon: const Icon(Icons.add),
            ),
          if (_selectedPageIndex == 1)
            IconButton(
              tooltip: AppLocalizations.of(context).addPracticeExam,
              onPressed: _openAddPracticeExamOverlay,
              icon: const Icon(Icons.add),
            ),
        ],
      ),
      body: IndexedStack(index: _selectedPageIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: (index) {
          setState(() {
            _selectedPageIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb_outline),
            label: AppLocalizations.of(context).tips,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            label: AppLocalizations.of(context).exams,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: AppLocalizations.of(context).history,
          ),
        ],
      ),
    );
  }
}
