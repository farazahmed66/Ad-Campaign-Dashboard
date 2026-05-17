import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_icon_box.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/alert_card_shell.dart';
import 'package:flutter/material.dart';

class LiveMonitoringCard extends StatelessWidget {
  final String? timestamp;

  const LiveMonitoringCard({super.key, this.timestamp});

  @override
  Widget build(BuildContext context) {
    return AlertCardShell(
      child: Row(
        children: [
          const AppIconBox(
            icon: Icons.monitor_heart_outlined,
            color: AppColors.colorPrimary,
            size: 38,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Monitoring in real-time", style: AppTextStyles.titleM),
                const SizedBox(height: 4),
                Text(
                  timestamp != null
                      ? "Last updated: $timestamp"
                      : "Polling API every 30 seconds",
                  style: AppTextStyles.bodyS,
                ),
              ],
            ),
          ),
          Row(
            children: [
              Container(
                height: 8,
                width: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.greenAccent,
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                "Live",
                style: TextStyle(
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}