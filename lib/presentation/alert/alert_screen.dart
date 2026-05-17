import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/di/riverpod_setup.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/anomaly.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_live_metrics.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/alert_event.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/alert_card_shell.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/alert_header.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/anomaly_list.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/live_monitoring_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/notification_card.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(alertViewModelProvider);
    final vm = ref.read(alertViewModelProvider.notifier);

    ref.listen(alertViewModelProvider, (prev, next) {
      if (next.anomalyRes case Success<AnomalyResponse>(data: final data)) {
        final prevCount = prev?.anomalyRes is Success<AnomalyResponse>
            ? ((prev!.anomalyRes as Success<AnomalyResponse>)
                    .data
                    .anomalies
                    ?.length ??
                0)
            : 0;
        final newCount = data.anomalies?.length ?? 0;
        if (newCount > prevCount) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.colorCardAlt,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              content: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: AppColors.colorWarning),
                  const SizedBox(width: 10),
                  Text(
                    "${newCount - prevCount} new anomaly detected",
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          );
        }
      }
    });

    return Scaffold(
      backgroundColor: AppColors.colorPrimarySecondary,
      body: SafeArea(
        child: Column(
          children: [
            const AlertHeader(),
            Expanded(
              child: switch (state.liveMetricsRes) {
                Loading<CampaignLiveMetricsResponse>() => const Center(
                    child: CircularProgressIndicator(
                        color: AppColors.colorPrimary),
                  ),
                Failure<CampaignLiveMetricsResponse>(message: final msg) =>
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline,
                            color: AppColors.colorError, size: 48),
                        const SizedBox(height: 12),
                        Text(msg,
                            style: const TextStyle(color: Colors.white70),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: () => vm.onEvent(const RetryAlert()),
                          child: const Text(
                            "Retry",
                            style: TextStyle(
                                color: AppColors.colorPrimary,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                Success<CampaignLiveMetricsResponse>(data: final liveData) =>
                  _AlertContent(
                    liveData: liveData,
                    anomalyRes: state.anomalyRes,
                  ),
                Empty<CampaignLiveMetricsResponse>() =>
                  const SizedBox.shrink(),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AlertContent extends StatelessWidget {
  final CampaignLiveMetricsResponse liveData;
  final Result<AnomalyResponse> anomalyRes;

  const _AlertContent({required this.liveData, required this.anomalyRes});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LiveMonitoringCard(timestamp: liveData.timestamp),
          const SizedBox(height: 24),

          const Text("Recent Anomalies", style: AppTextStyles.screenTitle),
          const SizedBox(height: 18),

          switch (anomalyRes) {
            Loading<AnomalyResponse>() => const Center(
                child:
                    CircularProgressIndicator(color: AppColors.colorPrimary),
              ),
            Failure<AnomalyResponse>(message: final msg) => AlertCardShell(
                child: Text(
                  "Could not load anomalies: $msg",
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            Success<AnomalyResponse>(data: final data) =>
              AnomalyList(anomalies: data.anomalies ?? []),
            Empty<AnomalyResponse>() => const SizedBox.shrink(),
          },

          const SizedBox(height: 22),
          const NotificationCard(),
        ],
      ),
    );
  }
}
