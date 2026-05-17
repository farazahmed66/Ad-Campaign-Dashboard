import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:flutter/material.dart';

class StatusTag extends StatelessWidget {
  final String title;
  final Color color;

  const StatusTag({super.key, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        title,
        style: AppTextStyles.tiny.copyWith(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}