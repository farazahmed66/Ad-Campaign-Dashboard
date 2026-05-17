import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/anomaly.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/alert_card_shell.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/alert_metric_card.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_icon_box.dart';
import 'package:flutter/material.dart';

class AlertCard extends StatelessWidget {
  final String type;
  final String title;
  final String time;
  final String message;
  final String metricValue;
  final String expectedValue;
  final String change;
  final bool isSpike;

  const AlertCard({
    super.key,
    required this.type,
    required this.title,
    required this.time,
    required this.message,
    required this.metricValue,
    required this.expectedValue,
    required this.change,
    required this.isSpike,
  });

  factory AlertCard.fromAnomaly(Anomaly anomaly) {
    final type = anomaly.type ?? 'anomaly';
    final isSpike = type.contains('spike') || type.contains('high');

    return AlertCard(
      type: _formatType(type),
      title: anomaly.campaignName ?? "Campaign",
      time: anomaly.detectedAt ?? "just now",
      message: anomaly.message ?? "Anomaly detected",
      metricValue:
          anomaly.value != null ? anomaly.value!.toStringAsFixed(2) : "—",
      expectedValue: anomaly.expectedValue != null
          ? anomaly.expectedValue!.toStringAsFixed(2)
          : "—",
      change: anomaly.changePercent != null
          ? "${anomaly.changePercent! >= 0 ? "+" : ""}${anomaly.changePercent!.toStringAsFixed(1)}%"
          : "—",
      isSpike: isSpike,
    );
  }

  static String _formatType(String raw) {
    return raw
        .split('_')
        .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final accentColor =
        isSpike ? AppColors.colorError : AppColors.colorWarning;

    return AlertCardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppIconBox(
                icon: isSpike ? Icons.trending_up : Icons.trending_down,
                color: accentColor,
                size: 36,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: .12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        type,
                        style: AppTextStyles.tiny.copyWith(
                          color: accentColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(title, style: AppTextStyles.titleM),
                  ],
                ),
              ),
              Text(time, style: AppTextStyles.caption),
            ],
          ),
          const SizedBox(height: 18),
          Text(message, style: AppTextStyles.bodyStrong),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: AlertMetricCard(
                  title: "Actual",
                  value: metricValue,
                  icon: Icons.show_chart,
                  color: accentColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AlertMetricCard(
                  title: "Expected",
                  value: expectedValue,
                  icon: Icons.keyboard_return,
                  color: AppColors.colorPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AlertMetricCard(
                  title: "Change",
                  value: change,
                  icon: isSpike ? Icons.trending_up : Icons.trending_down,
                  color: accentColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
