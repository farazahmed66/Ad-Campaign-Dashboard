import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_icon_box.dart';
import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/forecast.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/details_card.dart';
import 'package:flutter/material.dart';

class RecommendationCard extends StatelessWidget {
  final Result<ForecastResponse> forecastRes;

  const RecommendationCard({super.key, required this.forecastRes});

  @override
  Widget build(BuildContext context) {
    String headline = "CTR forecast available";
    String subtext = "Review the chart above for details";
    bool isPositive = true;

    if (forecastRes case Success<ForecastResponse>(data: final data)) {
      final points = data.forecast ?? [];
      if (points.length >= 2) {
        final first = points.first.predictedCtr ?? 0;
        final last = points.last.predictedCtr ?? 0;
        if (first > 0) {
          final change = ((last - first) / first * 100);
          isPositive = change >= 0;
          final sign = change >= 0 ? "+" : "";
          headline =
              "CTR predicted to ${change >= 0 ? "rise" : "fall"} $sign${change.abs().toStringAsFixed(1)}%";
          subtext = change >= 0
              ? "Consider increasing budget to maximize results"
              : "Consider pausing or adjusting creative to improve CTR";
        }
      }
    } else if (forecastRes is Loading) {
      headline = "Loading forecast...";
      subtext = "Sending history to ML API";
    } else if (forecastRes is Failure) {
      headline = "Forecast unavailable";
      subtext = "Could not reach the ML Forecast API";
      isPositive = false;
    } else if (forecastRes is Empty) {
      headline = "Forecast unavailable";
      subtext = "No historical data to generate a forecast";
      isPositive = false;
    }

    final color = isPositive ? Colors.greenAccent : AppColors.colorWarning;
    final bgColor = isPositive ? Colors.green : Colors.orange;
    final icon = isPositive ? Icons.trending_up : Icons.trending_down;

    return DetailsCard(
      child: Row(
        children: [
          AppIconBox(icon: icon, color: bgColor, iconColor: color),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Budget Recommendation",
                  style: AppTextStyles.bodyS.copyWith(color: color, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Text(headline, style: AppTextStyles.titleM),
                const SizedBox(height: 6),
                Text(subtext, style: AppTextStyles.bodyS),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color.withValues(alpha: .4)),
            ),
            child: Text(
              "View Chart",
              style: TextStyle(color: color, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}