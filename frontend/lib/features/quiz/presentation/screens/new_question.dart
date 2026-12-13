import 'package:flutter/material.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class NewQuestion extends StatefulWidget {
  const NewQuestion({
    super.key,
    required this.subtopics,
    required this.onAddQuestion,
  });

  final List<Subtopic> subtopics;
  final Future<void> Function(
    String markdownText,
    String? explanationMarkdown,
    String subtopicId,
  )
  onAddQuestion;

  @override
  State<NewQuestion> createState() {
    return _NewQuestionState();
  }
}

class _NewQuestionState extends State<NewQuestion> {
  final _markdownTextController = TextEditingController();
  final _explanationMarkdownController = TextEditingController();
  String? _selectedSubtopicId;
  bool _isSaving = false;

  Future<void> _submitQuestionData() async {
    final enteredText = _markdownTextController.text.trim();
    final enteredExplanation = _explanationMarkdownController.text.trim();

    if (enteredText.isEmpty || _selectedSubtopicId == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(AppLocalizations.of(context).invalidInput),
          content: Text(
            AppLocalizations.of(context).enterAQuestionAndSelectASubtopic,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },
              child: Text(AppLocalizations.of(context).okay),
            ),
          ],
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      await widget.onAddQuestion(
        enteredText,
        enteredExplanation.isEmpty ? null : enteredExplanation,
        _selectedSubtopicId!,
      );

      if (mounted) {
        Navigator.pop(context);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _markdownTextController.dispose();
    _explanationMarkdownController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 16, 16, keyboardSpace + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _markdownTextController,
            maxLength: 300,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).question,
              alignLabelWithHint: true,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _selectedSubtopicId,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).subtopic,
            ),
            items: widget.subtopics
                .map(
                  (subtopic) => DropdownMenuItem(
                    value: subtopic.id,
                    child: Text(subtopic.name, overflow: TextOverflow.ellipsis),
                  ),
                )
                .toList(),
            onChanged: _isSaving
                ? null
                : (value) {
                    setState(() {
                      _selectedSubtopicId = value;
                    });
                  },
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _explanationMarkdownController,
            maxLength: 2000,
            maxLines: 6,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).explanationOptional,
              alignLabelWithHint: true,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _isSaving
                    ? null
                    : () {
                        Navigator.pop(context);
                      },
                child: Text(AppLocalizations.of(context).cancel),
              ),
              const SizedBox(width: 8),
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _isSaving ? null : _submitQuestionData,
                child: _isSaving
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(AppLocalizations.of(context).saveQuestion),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
