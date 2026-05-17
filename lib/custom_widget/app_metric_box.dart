import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppMetricBox extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color? iconColor;
  final Color? backgroundColor;
  final TextStyle? valueStyle;
  final TextStyle? labelStyle;

  const AppMetricBox({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.iconColor,
    this.backgroundColor,
    this.valueStyle,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.colorPrimaryVariantSecondary,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: .04)),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor ?? AppColors.colorPrimary, size: 18),
          const SizedBox(height: 8),
          Text(value, textAlign: TextAlign.center, style: valueStyle ?? AppTextStyles.valueL),
          const SizedBox(height: 4),
          Text(label, textAlign: TextAlign.center, style: labelStyle ?? AppTextStyles.caption),
        ],
      ),
    );
  }
}
