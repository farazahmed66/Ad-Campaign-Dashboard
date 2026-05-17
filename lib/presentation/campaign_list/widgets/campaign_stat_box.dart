import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_metric_box.dart';
import 'package:flutter/material.dart';

class CampaignStatBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const CampaignStatBox({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) => AppMetricBox(
        icon: icon,
        value: value,
        label: title,
        backgroundColor: AppColors.bgLight,
        labelStyle: AppTextStyles.caption.copyWith(
          color: Colors.white.withValues(alpha: .5),
        ),
      );
}
