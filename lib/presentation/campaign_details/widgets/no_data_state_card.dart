import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/state_card.dart';
import 'package:flutter/material.dart';

class NoDataStateCard extends StatelessWidget {
  const NoDataStateCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const StateCard(
      title: "No data",
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2_outlined, color: Colors.white54, size: 36),
          SizedBox(height: 14),
          Text(
            "No data available",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white),
          ),
          SizedBox(height: 6),
          Text(
            "There is no data to display for this period.",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}