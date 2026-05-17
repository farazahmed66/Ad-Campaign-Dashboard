import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_history.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/forecast.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/chart_legend.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/ctr_chart.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/details_card.dart';
import 'package:flutter/material.dart';

class ChartCard extends StatelessWidget {
  final Result<CampaignHistoryResponse> historyRes;
  final Result<ForecastResponse> forecastRes;

  const ChartCard({
    super.key,
    required this.historyRes,
    required this.forecastRes,
  });

  @override
  Widget build(BuildContext context) {
    final history = switch (historyRes) {
      Success<CampaignHistoryResponse>(:final data) => data.history ?? <History>[],
      _ => <History>[],
    };
    final forecast = switch (forecastRes) {
      Success<ForecastResponse>(:final data) => data.forecast ?? <ForecastPoint>[],
      _ => <ForecastPoint>[],
    };

    return DetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Row(
                  children: [
                    Text(
                      "CTR Performance & Forecast",
                      style: AppTextStyles.cardTitle,
                    ),
                    SizedBox(width: 6),
                    Icon(Icons.info_outline, size: 16, color: AppColors.textSecondary),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white.withValues(alpha: .08)),
                ),
                child: const Row(
                  children: [
                    Text("30 Days", style: TextStyle(color: AppColors.textSecondary)),
                    SizedBox(width: 6),
                    Icon(Icons.keyboard_arrow_down,
                        color: AppColors.textSecondary, size: 18),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              ChartLegend(color: AppColors.colorPrimary, title: "Historical CTR"),
              SizedBox(width: 18),
              ChartLegend(
                  color: AppColors.colorForecast,
                  title: "Forecast CTR",
                  dashed: true),
            ],
          ),
          const SizedBox(height: 18),
          const Text("CTR (%)", style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 14),
          _buildChartArea(history, forecast),
        ],
      ),
    );
  }

  Widget _buildChartArea(List<History> history, List<ForecastPoint> forecast) {
    // Full-height loading while history is being fetched
    if (historyRes is Loading) {
      return const SizedBox(
        height: 220,
        child: Center(
          child: CircularProgressIndicator(color: AppColors.colorPrimary),
        ),
      );
    }

    // Explicit error state for history
    if (historyRes case Failure<CampaignHistoryResponse>(message: final msg)) {
      return SizedBox(
        height: 220,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: AppColors.colorError, size: 36),
              const SizedBox(height: 10),
              Text(msg, style: AppTextStyles.bodyS, textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    }

    // Empty state — no historical data returned
    if (history.isEmpty) {
      return const SizedBox(
        height: 220,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.show_chart, color: AppColors.textSecondary, size: 36),
              SizedBox(height: 10),
              Text("No historical data available", style: AppTextStyles.bodyS),
            ],
          ),
        ),
      );
    }

    // History loaded — show chart with optional forecast loading indicator
    return Stack(
      children: [
        CTRChart(history: history, forecast: forecast),
        if (forecastRes is Loading)
          Positioned(
            bottom: 8,
            right: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.colorForecast,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  "Loading forecast...",
                  style: AppTextStyles.tiny.copyWith(color: AppColors.colorForecast),
                ),
              ],
            ),
          ),
      ],
    );
  }
}