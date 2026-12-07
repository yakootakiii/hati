import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'surfaces.dart';

/// A calendar boundary in a newest-first feed. Keeping each heading with
/// its first row preserves lazy rendering and source order across pages.
class FeedDay extends StatelessWidget {
  const FeedDay({required this.date, super.key});

  final DateTime date;

  static bool startsGroup(DateTime current, DateTime? previous) =>
      previous == null ||
      !DateUtils.isSameDay(current.toLocal(), previous.toLocal());

  @override
  Widget build(BuildContext context) {
    final local = date.toLocal();
    final today = DateTime.now();
    final yesterday = DateTime(today.year, today.month, today.day - 1);
    final title = DateUtils.isSameDay(local, today)
        ? 'Today'
        : DateUtils.isSameDay(local, yesterday)
        ? 'Yesterday'
        : DateFormat.yMMMMd('en_PH').format(local);
    return SectionHeader(title);
  }
}
