import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_controller_provider.dart';
import 'package:frontend/features/flashcards/application/providers/topic_flashcards_stream_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_form.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_study_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

class FlashcardsScreen extends ConsumerStatefulWidget {
  const FlashcardsScreen({
    super.key,
    required this.topicId,
    required this.collectionName,
    required this.onAddFlashcardPressed,
  });

  final String topicId;
  final String collectionName;
  final VoidCallback onAddFlashcardPressed;

  @override
  ConsumerState<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends ConsumerState<FlashcardsScreen> {
  Future<void> _updateFlashcard(
    Flashcard flashcard,
    String frontMarkdown,
    String backMarkdown,
  ) async {
    await ref
        .read(flashcardsControllerProvider(flashcard.subtopicId))
        .updateFlashcard(
          id: flashcard.id,
          frontMarkdown: frontMarkdown,
          backMarkdown: backMarkdown,
        );

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(context).flashcardSuccessfullyUpdated,
        ),
      );
  }

  void _openEditOverlay(Flashcard flashcard) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => FlashcardForm(
        flashcard: flashcard,
        onSubmit: (frontMarkdown, backMarkdown) =>
            _updateFlashcard(flashcard, frontMarkdown, backMarkdown),
      ),
    );
  }

  Future<void> _confirmRemove(Flashcard flashcard) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).deleteFlashcard),
        content: Text(
          AppLocalizations.of(
            context,
          ).theCardAndItsReviewProgressWillBeDeletedPermanently,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          FilledButton(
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
        .read(flashcardsControllerProvider(flashcard.subtopicId))
        .removeFlashcard(flashcard.id);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        appDeleteSnackBar(AppLocalizations.of(context).flashcardDeleted),
      );
  }

  void _startReview(List<Flashcard> flashcards, {int initialIndex = 0}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FlashcardStudyScreen(
          flashcards: List.unmodifiable(flashcards),
          subtopicName: widget.collectionName,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flashcardsAsync = ref.watch(
      topicFlashcardsStreamProvider(widget.topicId),
    );

    return flashcardsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Text(AppLocalizations.of(context).couldNotLoadFlashcards),
      ),
      data: (flashcards) {
        if (flashcards.isEmpty) {
          return EmptyStateMessage(
            icon: Icons.style_outlined,
            title: AppLocalizations.of(context).noFlashcardsYet,
            message: AppLocalizations.of(
              context,
            ).createACardForOneOfThisTopicSSubtopics,
            buttonText: AppLocalizations.of(context).addFlashcard,
            onPressed: widget.onAddFlashcardPressed,
          );
        }

        return ResponsiveContent(
          maxWidth: 1100,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context).cardCount(flashcards.length),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => _startReview(flashcards),
                    icon: const Icon(Icons.play_arrow),
                    label: Text(AppLocalizations.of(context).reviewAll),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = ResponsiveBreakpoints.gridColumns(
                      constraints.maxWidth,
                    );

                    return GridView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: flashcards.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisExtent: 118,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemBuilder: (context, index) {
                        final flashcard = flashcards[index];

                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () =>
                                _startReview(flashcards, initialIndex: index),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
                              child: Row(
                                children: [
                                  const Icon(Icons.style_outlined),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      flashcard.frontMarkdown,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyLarge,
                                    ),
                                  ),
                                  PopupMenuButton<_FlashcardAction>(
                                    tooltip: AppLocalizations.of(
                                      context,
                                    ).flashcardActions,
                                    onSelected: (action) {
                                      switch (action) {
                                        case _FlashcardAction.edit:
                                          _openEditOverlay(flashcard);
                                        case _FlashcardAction.delete:
                                          _confirmRemove(flashcard);
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      PopupMenuItem(
                                        value: _FlashcardAction.edit,
                                        child: ListTile(
                                          leading: Icon(Icons.edit_outlined),
                                          title: Text(
                                            AppLocalizations.of(context).edit,
                                          ),
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                      PopupMenuItem(
                                        value: _FlashcardAction.delete,
                                        child: ListTile(
                                          leading: Icon(Icons.delete_outline),
                                          title: Text(
                                            AppLocalizations.of(context).delete,
                                          ),
                                          contentPadding: EdgeInsets.zero,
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
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

enum _FlashcardAction { edit, delete }
