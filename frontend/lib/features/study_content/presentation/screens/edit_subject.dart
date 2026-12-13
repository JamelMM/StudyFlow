import 'package:flutter/material.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class EditSubject extends StatefulWidget {
  const EditSubject({
    super.key,
    required this.subject,
    required this.onUpdateSubject,
  });

  final Subject subject;
  final void Function(String name) onUpdateSubject;

  @override
  State<EditSubject> createState() {
    return _EditSubjectState();
  }
}

class _EditSubjectState extends State<EditSubject> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.subject.name);
  }

  void _submitSubjectData() {
    final enteredName = _nameController.text.trim();

    if (enteredName.isEmpty) {
      return;
    }

    widget.onUpdateSubject(enteredName);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, keyboardSpace + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            maxLength: 50,
            decoration: InputDecoration(
              label: Text(AppLocalizations.of(context).subjectName),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _submitSubjectData,
                child: Text(AppLocalizations.of(context).save),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(AppLocalizations.of(context).cancel),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
