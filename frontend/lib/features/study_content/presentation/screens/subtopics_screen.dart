import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/controllers/subtopics_controller.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/study_content/application/providers/subtopics_stream_provider.dart';
import 'package:frontend/features/study_content/presentation/screens/edit_subtopic.dart';
import 'package:frontend/features/study_content/presentation/screens/subtopic_detail_screen.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/l10n/app_localizations.dart';

class SubtopicsScreen extends ConsumerStatefulWidget {
  const SubtopicsScreen({
    super.key,
    required this.topic,
    required this.onAddSubtopicPressed,
  });

  final Topic topic;
  final VoidCallback onAddSubtopicPressed;

  @override
  ConsumerState<SubtopicsScreen> createState() => _SubtopicsScreenState();
}

class _SubtopicsScreenState extends ConsumerState<SubtopicsScreen> {
  Future<void> _updateSubtopic(Subtopic subtopic, String name) async {
    await ref
        .read(subtopicsControllerProvider(widget.topic.id))
        .updateSubtopic(id: subtopic.id, name: name);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(context).subtopicSuccessfullyUpdated,
        ),
      );
  }

  void _openEditSubtopicOverlay(Subtopic subtopic) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => EditSubtopic(
        subtopic: subtopic,
        onUpdateSubtopic: (name) => _updateSubtopic(subtopic, name),
      ),
    );
  }

  Future<void> _confirmRemoveSubtopic(Subtopic subtopic) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).deleteSubtopic),
        content: Text(
          AppLocalizations.of(
            context,
          ).thisWillDeleteItsNotesAndStudyModeQuestionsPracticeExamQuestionsWillBeKeptWithoutASubtopic,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppLocalizations.of(context).delete),
          ),
        ],
      ),
    );

    if (shouldDelete != true) {
      return;
    }

    await ref
        .read(subtopicsControllerProvider(widget.topic.id))
        .removeSubtopic(subtopic.id);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        appDeleteSnackBar(AppLocalizations.of(context).subtopicDeleted),
      );
  }

  @override
  Widget build(BuildContext context) {
    final subtopicsAsync = ref.watch(subtopicsStreamProvider(widget.topic.id));

    final content = subtopicsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Text(AppLocalizations.of(context).couldNotLoadSubtopics),
      ),
      data: (subtopics) {
        if (subtopics.isEmpty) {
          return EmptyStateMessage(
            icon: Icons.account_tree_outlined,
            title: AppLocalizations.of(context).noSubtopicsYet,
            message: AppLocalizations.of(
              context,
            ).divideThisTopicIntoFocusedLearningSections,
            buttonText: AppLocalizations.of(context).addSubtopic,
            onPressed: widget.onAddSubtopicPressed,
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = ResponsiveBreakpoints.gridColumns(
              constraints.maxWidth,
            );

            return GridView.builder(
              padding: EdgeInsets.zero,
              itemCount: subtopics.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisExtent: 72,
                mainAxisSpacing: 6,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final subtopic = subtopics[index];

                return Card(
                  elevation: 1,
                  margin: EdgeInsets.zero,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SubtopicDetailScreen(subtopic: subtopic),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 8, 4, 8),
                      child: Row(
                        children: [
                          const Icon(Icons.folder_outlined, size: 22),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              subtopic.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') {
                                _openEditSubtopicOverlay(subtopic);
                              } else if (value == 'delete') {
                                _confirmRemoveSubtopic(subtopic);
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

    return ResponsiveContent(
      maxWidth: 1100,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        children: [
          Text(
            AppLocalizations.of(context).subtopics,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(child: content),
        ],
      ),
    );
  }
}
