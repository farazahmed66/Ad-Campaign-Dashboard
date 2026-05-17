import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:flutter/material.dart';

class CampaignSearchBar extends StatelessWidget {
  const CampaignSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.colorSurface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: .06)),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.white.withValues(alpha: .7)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "Search Campaigns...",
              style: AppTextStyles.body.copyWith(color: Colors.white.withValues(alpha: .5)),
            ),
          ),
          Icon(Icons.tune, color: Colors.white.withValues(alpha: .7)),
        ],
      ),
    );
  }
}