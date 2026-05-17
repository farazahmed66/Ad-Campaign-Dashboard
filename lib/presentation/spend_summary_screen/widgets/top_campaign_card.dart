import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_summary.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/campaign_row.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_formatter.dart';
import 'package:flutter/material.dart';

class TopCampaignCard extends StatelessWidget {
  final Summary? summary;

  const TopCampaignCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final campaigns = summary?.topCampaigns ?? [];

    return SpendCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Top Campaigns by CTR", style: AppTextStyles.cardTitle),
          const SizedBox(height: 12),
          if (campaigns.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: Text(
                  "No campaigns",
                  style: TextStyle(color: Colors.white54),
                ),
              ),
            )
          else
            for (int i = 0; i < campaigns.length; i++) ...[
              if (i > 0) const Divider(color: AppColors.colorDivider),
              CampaignRow(
                index: "${i + 1}",
                title: campaigns[i].name ?? "—",
                ctr: "${(campaigns[i].ctr ?? 0).toStringAsFixed(1)}%",
                spend: "${fmtNumber(campaigns[i].spend)} SAR",
              ),
            ],
        ],
      ),
    );
  }
}
