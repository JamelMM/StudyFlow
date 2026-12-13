import 'package:flutter/material.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/l10n/app_localizations.dart';

class StudyNoteListItem extends StatelessWidget {
  const StudyNoteListItem({
    super.key,
    required this.note,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final StudyNote note;
  final void Function() onTap;
  final void Function() onEdit;
  final void Function() onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.notes),
              const SizedBox(width: 12),
              Expanded(child: Text(note.name)),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    onEdit();
                  }

                  if (value == 'delete') {
                    onDelete();
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'edit',
                    child: Text(AppLocalizations.of(context).edit),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text(AppLocalizations.of(context).delete),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
