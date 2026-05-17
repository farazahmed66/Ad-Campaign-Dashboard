import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/state_card.dart';
import 'package:flutter/material.dart';

class ErrorStateCard extends StatelessWidget {
  const ErrorStateCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const StateCard(
      title: "Error",
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: AppColors.colorError, size: 36),
          SizedBox(height: 14),
          Text(
            "Failed to load data",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white),
          ),
          SizedBox(height: 6),
          Text(
            "Something went wrong",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
          SizedBox(height: 12),
          Text(
            "Retry",
            style: TextStyle(
              color: AppColors.colorPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}