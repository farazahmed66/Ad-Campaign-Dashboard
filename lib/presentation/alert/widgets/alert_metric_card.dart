import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_metric_box.dart';
import 'package:flutter/material.dart';

class AlertMetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const AlertMetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => AppMetricBox(
        icon: icon,
        value: value,
        label: title,
        iconColor: color,
        backgroundColor: AppColors.colorCardAlt,
      );
}
