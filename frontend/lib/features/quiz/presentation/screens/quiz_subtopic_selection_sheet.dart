import 'package:flutter/material.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class QuizSubtopicSelectionSheet extends StatefulWidget {
  const QuizSubtopicSelectionSheet({super.key, required this.subtopics});

  final List<Subtopic> subtopics;

  @override
  State<QuizSubtopicSelectionSheet> createState() =>
      _QuizSubtopicSelectionSheetState();
}

class _QuizSubtopicSelectionSheetState
    extends State<QuizSubtopicSelectionSheet> {
  late final Set<String> _selectedIds;

  @override
  void initState() {
    super.initState();
    _selectedIds = widget.subtopics.map((subtopic) => subtopic.id).toSet();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppLocalizations.of(context).chooseSubtopics,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              AppLocalizations.of(
                context,
              ).selectOneForFocusedPracticeOrSeveralForAMixedQuiz,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: widget.subtopics
                    .map(
                      (subtopic) => CheckboxListTile(
                        value: _selectedIds.contains(subtopic.id),
                        title: Text(subtopic.name),
                        contentPadding: EdgeInsets.zero,
                        onChanged: (selected) {
                          setState(() {
                            if (selected == true) {
                              _selectedIds.add(subtopic.id);
                            } else {
                              _selectedIds.remove(subtopic.id);
                            }
                          });
                        },
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 4,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(AppLocalizations.of(context).cancel),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      if (_selectedIds.length == widget.subtopics.length) {
                        _selectedIds.clear();
                      } else {
                        _selectedIds
                          ..clear()
                          ..addAll(
                            widget.subtopics.map((subtopic) => subtopic.id),
                          );
                      }
                    });
                  },
                  child: Text(
                    _selectedIds.length == widget.subtopics.length
                        ? AppLocalizations.of(context).clearAll
                        : AppLocalizations.of(context).selectAll,
                  ),
                ),
                FilledButton(
                  style: appPrimaryButtonStyle(context),
                  onPressed: _selectedIds.isEmpty
                      ? null
                      : () => Navigator.pop(context, Set.of(_selectedIds)),
                  child: Text(AppLocalizations.of(context).startQuiz),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
