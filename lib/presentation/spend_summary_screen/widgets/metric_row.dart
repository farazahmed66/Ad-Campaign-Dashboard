import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_summary.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/metric_box.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_formatter.dart';
import 'package:flutter/material.dart';

class MetricRow extends StatelessWidget {
  final Summary? summary;

  const MetricRow({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MetricBox(
            icon: Icons.remove_red_eye_outlined,
            label: "Impressions",
            value: fmtNumber(summary?.totalImpressions),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: MetricBox(
            icon: Icons.ads_click_outlined,
            label: "Clicks",
            value: fmtNumber(summary?.totalClicks),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: MetricBox(
            icon: Icons.percent,
            label: "Overall CTR",
            value: "${(summary?.overallCtr ?? 0).toStringAsFixed(1)}%",
          ),
        ),
      ],
    );
  }
}