import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_icon_box.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_summary.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_formatter.dart';
import 'package:flutter/material.dart';

class TotalSpendCard extends StatelessWidget {
  final Summary? summary;

  const TotalSpendCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return SpendCard(
      child: Row(
        children: [
          const AppIconBox(
            icon: Icons.trending_up,
            color: Colors.green,
            iconColor: Colors.greenAccent,
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Total Spend", style: AppTextStyles.bodyS),
              const SizedBox(height: 4),
              Text("${fmtNumber(summary?.totalSpend)} SAR", style: AppTextStyles.heroValue),
            ],
          ),
        ],
      ),
    );
  }
}
