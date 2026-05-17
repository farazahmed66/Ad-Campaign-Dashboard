import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppScreenHeader extends StatelessWidget {
  final String title;
  final List<Widget>? actions;

  const AppScreenHeader({super.key, required this.title, this.actions});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.colorHeaderGradientStart, AppColors.colorDrawerBg],
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.bar_chart_rounded, color: AppColors.colorPrimary),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: AppTextStyles.screenTitle)),
          if (actions != null) ...actions!,
        ],
      ),
    );
  }
}
