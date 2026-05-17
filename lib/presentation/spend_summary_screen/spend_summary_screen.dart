import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/di/riverpod_setup.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_summary.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/spend_summary_event.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/date_range_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/metric_row.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_channel_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_header.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/top_campaign_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/total_spend_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class SpendSummaryScreen extends ConsumerWidget {
  const SpendSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(spendSummaryViewModelProvider);

    return Scaffold(
      backgroundColor: AppColors.colorPrimarySecondary,
      body: SafeArea(
        child: Column(
          children: [
            const SpendHeader(),
            switch (state.summaryRes) {
              Success<CampaignSummaryResponse>(data: final data) => Expanded(
                  child: _SummaryContent(
                    summary: data.summary,
                    selectedDays: state.selectedDays,
                    onDaysChanged: (d) => ref
                        .read(spendSummaryViewModelProvider.notifier)
                        .onEvent(ChangeDateRange(d)),
                  ),
                ),
              Loading<CampaignSummaryResponse>() => const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.colorPrimary),
                  ),
                ),
              Failure<CampaignSummaryResponse>(message: final msg) => Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline, color: AppColors.colorError, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          msg,
                          style: const TextStyle(color: Colors.white70),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: () => ref
                              .read(spendSummaryViewModelProvider.notifier)
                              .onEvent(const RetrySummary()),
                          child: const Text(
                            "Retry",
                            style: TextStyle(
                              color: AppColors.colorPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              Empty<CampaignSummaryResponse>() => const Expanded(
                  child: Center(
                    child: Text(
                      "No data available.",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                ),
            },
          ],
        ),
      ),
    );
  }
}

class _SummaryContent extends StatelessWidget {
  final Summary? summary;
  final int selectedDays;
  final ValueChanged<int> onDaysChanged;

  const _SummaryContent({
    required this.summary,
    required this.selectedDays,
    required this.onDaysChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      child: Column(
        children: [
          TotalSpendCard(summary: summary),
          const SizedBox(height: 16),
          MetricRow(summary: summary),
          const SizedBox(height: 16),
          SpendChannelCard(summary: summary),
          const SizedBox(height: 16),
          TopCampaignCard(summary: summary),
          const SizedBox(height: 16),
          DateRangeCard(selectedDays: selectedDays, onDaysChanged: onDaysChanged),
        ],
      ),
    );
  }
}
