import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/extensions.dart';
import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/di/riverpod_setup.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_details.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_history.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/forecast.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/campaign_details_event.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/chart_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/details_header.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/details_metric_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/recommendation_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/error_state_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/loading_state_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/no_data_state_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CampaignDetailsScreen extends ConsumerWidget {
  final String campaignId;

  const CampaignDetailsScreen({super.key, required this.campaignId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(campaignDetailsViewModelProvider(campaignId));

    return Scaffold(
      backgroundColor: AppColors.colorPrimarySecondary,
      body: SafeArea(
        child: switch (state.detailsRes) {
          Loading<CampaignDetailsResponse>() => const Center(
              child: CircularProgressIndicator(color: AppColors.colorPrimary),
            ),
          Failure<CampaignDetailsResponse>(message: final msg) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline,
                      color: AppColors.colorError, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    msg,
                    style: const TextStyle(color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => ref
                        .read(campaignDetailsViewModelProvider(campaignId)
                            .notifier)
                        .onEvent(const RetryDetails()),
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
          Success<CampaignDetailsResponse>(data: final data) => _DetailsContent(
              campaign: data.campaign,
              historyRes: state.historyRes,
              forecastRes: state.forecastRes,
            ),
          Empty<CampaignDetailsResponse>() => const Center(
              child: CircularProgressIndicator(color: AppColors.colorPrimary),
            ),
        },
      ),
    );
  }
}

class _DetailsContent extends StatelessWidget {
  final Campaign? campaign;
  final Result<CampaignHistoryResponse> historyRes;
  final Result<ForecastResponse> forecastRes;

  const _DetailsContent({
    required this.campaign,
    required this.historyRes,
    required this.forecastRes,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DetailsHeader(campaign: campaign),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: DetailsMetricCard(
                  icon: Icons.remove_red_eye_outlined,
                  title: "Impressions",
                  value: (campaign?.impressions ?? 0).toCompact(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DetailsMetricCard(
                  icon: Icons.ads_click_outlined,
                  title: "Clicks",
                  value: (campaign?.clicks ?? 0).toCompact(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DetailsMetricCard(
                  icon: Icons.trending_up,
                  title: "CTR",
                  value: "${(campaign?.ctr ?? 0).toStringAsFixed(2)}%",
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DetailsMetricCard(
                  icon: Icons.account_balance_wallet_outlined,
                  title: "Total spend",
                  value: "${(campaign?.spend ?? 0).toCompact()} SAR",
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),
          switch (historyRes) {
            Loading<CampaignHistoryResponse>() ||
            Empty<CampaignHistoryResponse>() =>
              const LoadingStateCard(),
            Failure<CampaignHistoryResponse>() => const ErrorStateCard(),
            Success<CampaignHistoryResponse>(data: final data)
                when (data.history ?? []).isEmpty =>
              const NoDataStateCard(),
            Success<CampaignHistoryResponse>() => Column(
                children: [
                  ChartCard(historyRes: historyRes, forecastRes: forecastRes),
                  const SizedBox(height: 18),
                  RecommendationCard(forecastRes: forecastRes),
                ],
              ),
          },
          const SizedBox(height: 22),
        ],
      ),
    );
  }
}
