import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:flutter/material.dart';

class ChartLegend extends StatelessWidget {
  final Color color;
  final String title;
  final bool dashed;

  const ChartLegend({
    super.key,
    required this.color,
    required this.title,
    this.dashed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (dashed)
          Row(
            children: [
              Container(width: 5, height: 2, color: color),
              const SizedBox(width: 2),
              Container(width: 4, height: 2, color: color),
              const SizedBox(width: 2),
              Container(width: 3, height: 2, color: color),
            ],
          )
        else
          Container(width: 16, height: 2, color: color),
        const SizedBox(width: 8),
        Text(title, style: AppTextStyles.caption),
      ],
    );
  }
}