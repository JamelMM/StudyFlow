import 'package:flutter/material.dart';
import 'package:frontend/features/study_content/application/providers/subjects_stream_provider.dart';
import 'package:frontend/features/study_content/presentation/screens/edit_subject.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/features/study_content/presentation/screens/topics_screen.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/features/study_content/presentation/screens/new_subject.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/controllers/subjects_controller.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/l10n/app_localizations.dart';

class SubjectScreen extends ConsumerStatefulWidget {
  const SubjectScreen({super.key});

  @override
  ConsumerState<SubjectScreen> createState() {
    return _SubjectScreenState();
  }
}

class _SubjectScreenState extends ConsumerState<SubjectScreen> {
  void _openAddSubjectOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width),
      builder: (ctx) => NewSubject(onAddSubject: _addSubject),
    );
  }

  Future<void> _addSubject(String name) async {
    await ref.read(subjectsControllerProvider).addSubject(name);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appSuccessSnackBar(
        AppLocalizations.of(context).subjectSuccessfullyCreated,
      ),
    );
  }

  Future<void> _removeSubject(Subject subject) async {
    await ref.read(subjectsControllerProvider).removeSubject(subject.id);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appDeleteSnackBar(AppLocalizations.of(context).subjectDeleted),
    );
  }

  Future<bool> _confirmRemoveSubject(Subject subject) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context).deleteSubject),
          content: Text(
            AppLocalizations.of(
              context,
            ).thisWillAlsoDeleteItsTopicsNotesQuizzesQuestionsAndAnswers,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx, false);
              },
              child: Text(AppLocalizations.of(context).cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx, true);
              },
              child: Text(AppLocalizations.of(context).delete),
            ),
          ],
        );
      },
    );

    return shouldDelete == true;
  }

  void _openEditSubjectOverlay(Subject subject) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width),
      builder: (ctx) {
        return EditSubject(
          subject: subject,
          onUpdateSubject: (name) {
            _updateSubject(subject: subject, name: name);
          },
        );
      },
    );
  }

  Future<void> _updateSubject({
    required Subject subject,
    required String name,
  }) async {
    await ref
        .read(subjectsControllerProvider)
        .updateSubject(id: subject.id, name: name);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appSuccessSnackBar(
        AppLocalizations.of(context).subjectSuccessfullyUpdated,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subjectsAsync = ref.watch(subjectsStreamProvider);

    final mainContent = subjectsAsync.when(
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
      error: (error, stackTrace) {
        return Center(
          child: Text(AppLocalizations.of(context).couldNotLoadSubjects),
        );
      },
      data: (subjects) {
        if (subjects.isEmpty) {
          return EmptyStateMessage(
            icon: Icons.menu_book_outlined,
            title: AppLocalizations.of(context).noSubjectsYet,
            message: AppLocalizations.of(context).createYourFirstSubject,
            buttonText: AppLocalizations.of(context).addSubject,
            onPressed: _openAddSubjectOverlay,
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = ResponsiveBreakpoints.gridColumns(
              constraints.maxWidth,
            );

            return GridView.builder(
              padding: EdgeInsets.zero,
              itemCount: subjects.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisExtent: 88,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final subject = subjects[index];

                return Card(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TopicsScreen(subject: subject),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.school),
                          const SizedBox(width: 12),
                          Expanded(child: Text(subject.name)),
                          PopupMenuButton<String>(
                            onSelected: (value) async {
                              if (value == 'edit') {
                                _openEditSubjectOverlay(subject);
                              }

                              if (value == 'delete') {
                                final shouldRemove =
                                    await _confirmRemoveSubject(subject);

                                if (shouldRemove == true) {
                                  _removeSubject(subject);
                                }
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text(AppLocalizations.of(context).edit),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text(
                                  AppLocalizations.of(context).delete,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).appName),
        centerTitle: true,
        actions: [
          IconButton(onPressed: _openAddSubjectOverlay, icon: Icon(Icons.add)),
        ],
      ),
      body: ResponsiveContent(
        maxWidth: 1100,
        padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                AppLocalizations.of(context).subjects,
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            SizedBox(height: 30),
            Expanded(child: mainContent),
          ],
        ),
      ),
    );
  }
}
