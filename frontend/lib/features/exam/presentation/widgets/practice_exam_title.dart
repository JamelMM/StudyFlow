import 'package:flutter/material.dart';

class PracticeExamTitle extends StatelessWidget {
  const PracticeExamTitle(this.name, {super.key, this.style});

  final String name;
  final TextStyle? style;

  static final _simulation = RegExp(
    r'^(AP1|AP2|WiSo) Prüfungssimulation (\d+)(?: · (.*))?$',
  );
  static final _examPart = RegExp(r'^PB[12]\b');

  static String sectionLabel(String name) => switch (name) {
    'AP1' || 'AP2' || 'WiSo' => '$name FIAE',
    _ => name,
  };

  static String labelFor(String name) {
    final match = _simulation.firstMatch(name);
    final part = match?.group(1) == 'AP2'
        ? _examPart.stringMatch(match?.group(3) ?? '')
        : null;
    if (match == null) return name;
    return '${match.group(1)} ${match.group(2)}${part == null ? '' : ' · $part'} FIAE';
  }

  @override
  Widget build(BuildContext context) {
    final label = labelFor(name);
    final title = Text(
      label,
      style: style,
      maxLines: label == name ? 1 : 2,
      overflow: TextOverflow.ellipsis,
    );
    return label == name ? title : Tooltip(message: name, child: title);
  }
}
