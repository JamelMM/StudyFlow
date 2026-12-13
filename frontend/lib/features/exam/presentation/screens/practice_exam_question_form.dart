import 'package:flutter/material.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';
import 'package:frontend/features/exam/application/providers/practice_exam_subtopic_options_provider.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class PracticeExamQuestionForm extends StatefulWidget {
  const PracticeExamQuestionForm({
    super.key,
    this.question,
    required this.subtopicOptions,
    required this.onSubmit,
  });

  final PracticeExamQuestion? question;
  final List<PracticeExamSubtopicOption> subtopicOptions;
  final Future<bool> Function(
    String markdownText,
    String? explanationMarkdown,
    String? subtopicId,
  )
  onSubmit;

  @override
  State<PracticeExamQuestionForm> createState() =>
      _PracticeExamQuestionFormState();
}

class _PracticeExamQuestionFormState extends State<PracticeExamQuestionForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _markdownTextController;
  late final TextEditingController _explanationMarkdownController;
  String? _selectedSubtopicId;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    _markdownTextController = TextEditingController(
      text: widget.question?.markdownText ?? '',
    );
    _explanationMarkdownController = TextEditingController(
      text: widget.question?.explanationMarkdown ?? '',
    );
    _selectedSubtopicId = widget.question?.subtopicId;
  }

  @override
  void dispose() {
    _markdownTextController.dispose();
    _explanationMarkdownController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSaving) {
      return;
    }

    final isValid = _formKey.currentState?.validate() ?? false;

    if (!isValid) {
      return;
    }

    final markdownText = _markdownTextController.text.trim();
    final explanationText = _explanationMarkdownController.text.trim();

    setState(() {
      _isSaving = true;
    });

    try {
      final wasSaved = await widget.onSubmit(
        markdownText,
        explanationText.isEmpty ? null : explanationText,
        _selectedSubtopicId,
      );

      if (mounted && wasSaved) {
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
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.viewInsetsOf(context).bottom;
    final isEditing = widget.question != null;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 16, 16, keyboardSpace + 16),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _markdownTextController,
              autofocus: true,
              enabled: !_isSaving,
              maxLength: 500,
              minLines: 2,
              maxLines: 6,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context).question,
                helperText: AppLocalizations.of(context).markdownSupported,
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppLocalizations.of(context).enterAQuestion;
                }

                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedSubtopicId ?? '',
              isExpanded: true,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context).subtopic,
                helperText: AppLocalizations.of(context).optional,
              ),
              items: [
                DropdownMenuItem(
                  value: '',
                  child: Text(AppLocalizations.of(context).noSubtopic),
                ),
                ...widget.subtopicOptions.map(
                  (option) => DropdownMenuItem(
                    value: option.subtopicId,
                    child: Text(option.label, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ],
              onChanged: _isSaving
                  ? null
                  : (value) {
                      setState(() {
                        _selectedSubtopicId = value == null || value.isEmpty
                            ? null
                            : value;
                      });
                    },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _explanationMarkdownController,
              enabled: !_isSaving,
              minLines: 3,
              maxLines: 8,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context).explanation,
                helperText: AppLocalizations.of(
                  context,
                ).optionalMarkdownSupported,
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                FilledButton(
                  style: appPrimaryButtonStyle(context),
                  onPressed: _isSaving ? null : _submit,
                  child: _isSaving
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          isEditing
                              ? AppLocalizations.of(context).save
                              : AppLocalizations.of(context).createQuestion,
                        ),
                ),
                TextButton(
                  onPressed: _isSaving ? null : () => Navigator.pop(context),
                  child: Text(AppLocalizations.of(context).cancel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
