import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/study_content/presentation/screens/edit_topic.dart';
import 'package:frontend/features/study_content/presentation/screens/new_topic.dart';
import 'package:frontend/features/study_content/presentation/screens/topic_detail_screen.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/features/study_content/application/controllers/topics_controller.dart';
import 'package:frontend/features/study_content/application/providers/topics_stream_provider.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/l10n/app_localizations.dart';

class TopicsScreen extends ConsumerStatefulWidget {
  const TopicsScreen({super.key, required this.subject});

  final Subject subject;

  @override
  ConsumerState<TopicsScreen> createState() {
    return _TopicsScreenState();
  }
}

class _TopicsScreenState extends ConsumerState<TopicsScreen> {
  void _openAddTopicOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width),
      builder: (ctx) => NewTopic(onAddTopic: _addTopic),
    );
  }

  Future<void> _addTopic(String name) async {
    await ref
        .read(topicsControllerProvider(widget.subject.id))
        .addTopic(name: name);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appSuccessSnackBar(AppLocalizations.of(context).topicSuccessfullyCreated),
    );
  }

  Future<void> _removeTopic(Topic topic) async {
    await ref
        .read(topicsControllerProvider(widget.subject.id))
        .removeTopic(topic.id);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appDeleteSnackBar(AppLocalizations.of(context).topicDeleted),
    );
  }

  Future<bool> _confirmRemoveTopic(Topic topic) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context).deleteTopic),
          content: Text(
            AppLocalizations.of(
              context,
            ).thisWillAlsoDeleteItsNotesQuizQuestionsAndAnswers,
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

  void _openEditTopicOverlay(Topic topic) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width),
      builder: (ctx) {
        return EditTopic(
          topic: topic,
          onUpdateTopic: (name) {
            _updateTopic(topic: topic, name: name);
          },
        );
      },
    );
  }

  Future<void> _updateTopic({
    required Topic topic,
    required String name,
  }) async {
    await ref
        .read(topicsControllerProvider(widget.subject.id))
        .updateTopic(id: topic.id, name: name);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appSuccessSnackBar(AppLocalizations.of(context).topicSuccessfullyUpdated),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topicsAsync = ref.watch(topicsStreamProvider(widget.subject.id));

    Widget mainContent = topicsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) =>
          Center(child: Text(AppLocalizations.of(context).couldNotLoadTopics)),
      data: (topics) {
        if (topics.isEmpty) {
          return EmptyStateMessage(
            icon: Icons.create_new_folder_outlined,
            title: AppLocalizations.of(context).noTopicsYet,
            message: AppLocalizations.of(
              context,
            ).createYourFirstTopicForThisSubject,
            buttonText: AppLocalizations.of(context).addTopic,
            onPressed: _openAddTopicOverlay,
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = ResponsiveBreakpoints.gridColumns(
              constraints.maxWidth,
            );

            return GridView.builder(
              padding: EdgeInsets.zero,
              itemCount: topics.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisExtent: 88,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final topic = topics[index];
                return Card(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TopicDetailScreen(topic: topic),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.topic),
                          const SizedBox(width: 12),
                          Expanded(child: Text(topic.name)),
                          PopupMenuButton<String>(
                            onSelected: (value) async {
                              if (value == 'edit') {
                                _openEditTopicOverlay(topic);
                              }

                              if (value == 'delete') {
                                final shouldRemove = await _confirmRemoveTopic(
                                  topic,
                                );

                                if (shouldRemove == true) {
                                  _removeTopic(topic);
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
        title: Text(widget.subject.name),
        actions: [
          IconButton(
            onPressed: _openAddTopicOverlay,
            icon: const Icon(Icons.add),
          ),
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
                AppLocalizations.of(context).topics,
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Expanded(child: mainContent),
          ],
        ),
      ),
    );
  }
}
