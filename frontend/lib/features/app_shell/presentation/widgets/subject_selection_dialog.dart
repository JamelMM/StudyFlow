import 'package:flutter/material.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/l10n/app_localizations.dart';

class SubjectSelectionDialog extends StatefulWidget {
  const SubjectSelectionDialog({
    super.key,
    required this.subjects,
    required this.initialSelectedSubjectIds,
  });

  final List<Subject> subjects;
  final Set<String> initialSelectedSubjectIds;

  @override
  State<SubjectSelectionDialog> createState() => _SubjectSelectionDialogState();
}

class _SubjectSelectionDialogState extends State<SubjectSelectionDialog> {
  late final Set<String> _selectedSubjectIds;

  @override
  void initState() {
    super.initState();
    _selectedSubjectIds = {...widget.initialSelectedSubjectIds};
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final subjects = [...widget.subjects]
      ..sort((a, b) => a.name.compareTo(b.name));

    return AlertDialog(
      title: Text(l10n.chooseSubjects),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: subjects.length,
          itemBuilder: (context, index) {
            final subject = subjects[index];

            return CheckboxListTile(
              value: _selectedSubjectIds.contains(subject.id),
              title: Text(subject.name),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (selected) {
                setState(() {
                  if (selected == true) {
                    _selectedSubjectIds.add(subject.id);
                  } else {
                    _selectedSubjectIds.remove(subject.id);
                  }
                });
              },
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(_selectedSubjectIds.clear),
          child: Text(l10n.useAll),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            Set<String>.unmodifiable(_selectedSubjectIds),
          ),
          child: Text(l10n.apply),
        ),
      ],
    );
  }
}
