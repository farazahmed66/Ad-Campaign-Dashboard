import 'package:ad_campaign_performance_dashboard/custom_widget/app_selectable_chip.dart';
import 'package:flutter/material.dart';

class DateChip extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const DateChip({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => AppSelectableChip(
        title: title,
        selected: selected,
        onTap: onTap,
      );
}
