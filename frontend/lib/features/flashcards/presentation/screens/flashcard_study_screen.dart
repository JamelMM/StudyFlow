import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:frontend/core/widgets/markdown_tables.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_progress_controller_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_rating.dart';
import 'package:frontend/l10n/app_localizations.dart';

enum FlashcardSessionMode { review, browse }

class FlashcardStudyScreen extends ConsumerStatefulWidget {
  const FlashcardStudyScreen({
    super.key,
    required this.flashcards,
    required this.subtopicName,
    this.initialIndex = 0,
    this.sessionMode = FlashcardSessionMode.review,
  }) : assert(flashcards.length > 0);

  final List<Flashcard> flashcards;
  final String subtopicName;
  final int initialIndex;
  final FlashcardSessionMode sessionMode;

  @override
  ConsumerState<FlashcardStudyScreen> createState() =>
      _FlashcardStudyScreenState();
}

class _FlashcardStudyScreenState extends ConsumerState<FlashcardStudyScreen> {
  late int _currentIndex;
  var _showBack = false;
  var _isSavingRating = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex
        .clamp(0, widget.flashcards.length - 1)
        .toInt();
  }

  void _showPrevious() {
    if (_currentIndex == 0) {
      return;
    }

    setState(() {
      _currentIndex--;
      _showBack = false;
    });
  }

  void _showNext() {
    if (_currentIndex == widget.flashcards.length - 1) {
      return;
    }

    setState(() {
      _currentIndex++;
      _showBack = false;
    });
  }

  void _toggleSide() {
    setState(() {
      _showBack = !_showBack;
    });
  }

  Future<void> _rateFlashcard(FlashcardRating rating) async {
    if (widget.sessionMode != FlashcardSessionMode.review) {
      return;
    }
    if (_isSavingRating) {
      return;
    }

    final flashcard = widget.flashcards[_currentIndex];
    setState(() => _isSavingRating = true);

    try {
      await ref
          .read(flashcardProgressControllerProvider(flashcard.id))
          .rateFlashcard(rating: rating, reviewedAt: DateTime.now());

      if (!mounted) {
        return;
      }

      if (_currentIndex < widget.flashcards.length - 1) {
        setState(() {
          _currentIndex++;
          _showBack = false;
        });
        return;
      }

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text(AppLocalizations.of(context).reviewComplete),
          content: Text(
            AppLocalizations.of(
              context,
            ).reviewedFlashcards(widget.flashcards.length),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppLocalizations.of(context).finish),
            ),
          ],
        ),
      );

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (error, stackTrace) {
      debugPrint('Could not save flashcard progress: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).couldNotSaveFlashcardProgress,
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSavingRating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final flashcard = widget.flashcards[_currentIndex];
    final isLastCard = _currentIndex == widget.flashcards.length - 1;
    final isDesktop = ResponsiveBreakpoints.isDesktopOrWider(
      MediaQuery.sizeOf(context).width,
    );

    return Scaffold(
      appBar: AppBar(title: Text(widget.subtopicName)),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: isDesktop ? 1240 : 1100,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final useLandscapeLayout =
                  constraints.maxWidth >= 700 &&
                  constraints.maxWidth > constraints.maxHeight;
              final progress = Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppLocalizations.of(
                      context,
                    ).cardPosition(_currentIndex + 1, widget.flashcards.length),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (_currentIndex + 1) / widget.flashcards.length,
                  ),
                ],
              );
              final flipCard = _FlipCard(
                flashcard: flashcard,
                showBack: _showBack,
                onTap: _toggleSide,
                margin: isDesktop ? EdgeInsets.zero : null,
              );
              const cardAspectRatio = 1.35;
              final card = Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 700,
                    maxHeight: 520,
                  ),
                  child: AspectRatio(
                    aspectRatio: cardAspectRatio,
                    child: flipCard,
                  ),
                ),
              );
              final revealButton = FilledButton.icon(
                onPressed: _toggleSide,
                icon: Icon(_showBack ? Icons.visibility_off : Icons.visibility),
                label: Text(
                  _showBack
                      ? AppLocalizations.of(context).showFront
                      : AppLocalizations.of(context).showAnswer,
                ),
              );
              final previousButton = IconButton.filledTonal(
                tooltip: AppLocalizations.of(context).previousCard,
                onPressed: _currentIndex == 0 ? null : _showPrevious,
                icon: const Icon(Icons.arrow_back),
              );
              final nextButton = IconButton.filledTonal(
                tooltip: isLastCard
                    ? AppLocalizations.of(context).finish
                    : AppLocalizations.of(context).nextCard,
                onPressed: isLastCard
                    ? widget.sessionMode == FlashcardSessionMode.browse
                          ? () => Navigator.pop(context)
                          : null
                    : _showNext,
                icon: Icon(
                  isLastCard &&
                          widget.sessionMode == FlashcardSessionMode.browse
                      ? Icons.check
                      : Icons.arrow_forward,
                ),
              );
              final navigation = Row(
                children: [
                  previousButton,
                  const SizedBox(width: 12),
                  Expanded(child: revealButton),
                  const SizedBox(width: 12),
                  nextButton,
                ],
              );
              final showRatings =
                  _showBack &&
                  widget.sessionMode == FlashcardSessionMode.review;
              final ratings = _RatingButtons(
                isSaving: _isSavingRating,
                onRatingSelected: _rateFlashcard,
                vertical: isDesktop,
              );

              if (isDesktop) {
                const railWidth = 180.0;
                const railGap = 20.0;
                final cardWidth = math.min(
                  math.min(
                    760.0,
                    constraints.maxWidth - 2 * (railWidth + railGap),
                  ),
                  math.max(200.0, constraints.maxHeight * 0.56) *
                      cardAspectRatio,
                );
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(width: cardWidth, child: progress),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(width: railWidth + railGap),
                            SizedBox(
                              width: cardWidth,
                              child: Column(
                                children: [
                                  AspectRatio(
                                    aspectRatio: cardAspectRatio,
                                    child: flipCard,
                                  ),
                                  const SizedBox(height: 12),
                                  navigation,
                                ],
                              ),
                            ),
                            const SizedBox(width: railGap),
                            SizedBox(
                              width: railWidth,
                              child: showRatings ? ratings : null,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }

              if (useLandscapeLayout) {
                return Column(
                  children: [
                    progress,
                    const SizedBox(height: 12),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 5, child: card),
                          const SizedBox(width: 20),
                          Expanded(
                            flex: 4,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                revealButton,
                                if (showRatings) ...[
                                  const SizedBox(height: 12),
                                  ratings,
                                ],
                                const Spacer(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [previousButton, nextButton],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }

              return Column(
                children: [
                  progress,
                  const SizedBox(height: 16),
                  Expanded(child: card),
                  const SizedBox(height: 12),
                  navigation,
                  if (showRatings) ...[const SizedBox(height: 12), ratings],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _RatingButtons extends StatelessWidget {
  const _RatingButtons({
    required this.isSaving,
    required this.onRatingSelected,
    required this.vertical,
  });

  final bool isSaving;
  final ValueChanged<FlashcardRating> onRatingSelected;
  final bool vertical;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = vertical ? 1 : (constraints.maxWidth >= 600 ? 4 : 2);
        const spacing = 8.0;
        final buttonWidth =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            _RatingButton(
              width: buttonWidth,
              label: AppLocalizations.of(context).again,
              icon: Icons.replay,
              onPressed: isSaving
                  ? null
                  : () => onRatingSelected(FlashcardRating.again),
            ),
            _RatingButton(
              width: buttonWidth,
              label: AppLocalizations.of(context).hard,
              icon: Icons.sentiment_dissatisfied_outlined,
              onPressed: isSaving
                  ? null
                  : () => onRatingSelected(FlashcardRating.hard),
            ),
            _RatingButton(
              width: buttonWidth,
              label: AppLocalizations.of(context).good,
              icon: Icons.sentiment_satisfied_outlined,
              onPressed: isSaving
                  ? null
                  : () => onRatingSelected(FlashcardRating.good),
            ),
            _RatingButton(
              width: buttonWidth,
              label: AppLocalizations.of(context).easy,
              icon: Icons.sentiment_very_satisfied_outlined,
              onPressed: isSaving
                  ? null
                  : () => onRatingSelected(FlashcardRating.easy),
            ),
          ],
        );
      },
    );
  }
}

class _RatingButton extends StatelessWidget {
  const _RatingButton({
    required this.width,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final double width;
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: FilledButton.tonalIcon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }
}

class _FlipCard extends StatelessWidget {
  const _FlipCard({
    required this.flashcard,
    required this.showBack,
    required this.onTap,
    this.margin,
  });

  final Flashcard flashcard;
  final bool showBack;
  final VoidCallback onTap;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: showBack ? math.pi : 0),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      builder: (context, angle, child) {
        final showingBack = angle >= math.pi / 2;
        final visibleAngle = showingBack ? angle - math.pi : angle;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(visibleAngle),
          child: Card(
            margin: margin,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Icon(
                          showingBack
                              ? Icons.lightbulb_outline
                              : Icons.help_outline,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          showingBack
                              ? AppLocalizations.of(context).answer
                              : AppLocalizations.of(context).question,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const Divider(height: 28),
                    Expanded(
                      child: SingleChildScrollView(
                        child: MarkdownBody(
                          data: showingBack
                              ? flashcard.backMarkdown
                              : flashcard.frontMarkdown,
                          selectable: true,
                          styleSheet: readableTablesStyleSheet,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
