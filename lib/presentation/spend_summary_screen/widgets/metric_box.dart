import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_metric_box.dart';
import 'package:flutter/material.dart';

class MetricBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const MetricBox({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) => AppMetricBox(
        icon: icon,
        value: value,
        label: label,
        valueStyle: AppTextStyles.valueM,
        labelStyle: AppTextStyles.tiny.copyWith(
          color: Colors.white.withValues(alpha: .5),
        ),
      );
}
