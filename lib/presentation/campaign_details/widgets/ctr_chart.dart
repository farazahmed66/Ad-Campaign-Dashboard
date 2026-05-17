import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_history.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/forecast.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CTRChart extends StatelessWidget {
  final List<History> history;
  final List<ForecastPoint> forecast;

  const CTRChart({super.key, required this.history, required this.forecast});

  @override
  Widget build(BuildContext context) {
    final allPoints = _buildPoints();
    if (allPoints.historicalSpots.isEmpty) return const SizedBox(height: 220);

    final historicalSpots = allPoints.historicalSpots;
    final forecastSpots = allPoints.forecastSpots;
    final upperSpots = allPoints.upperSpots;
    final lowerSpots = allPoints.lowerSpots;
    final maxX = allPoints.maxX;
    final maxY = allPoints.maxY;
    final splitX = allPoints.splitX;

    final hasBand = upperSpots.isNotEmpty && lowerSpots.isNotEmpty;

    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          minY: 0,
          maxY: maxY,
          minX: 0,
          maxX: maxX,

          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: maxY / 4,
            getDrawingHorizontalLine: (_) => FlLine(
              color: Colors.white.withValues(alpha: .06),
              strokeWidth: 1,
            ),
          ),

          borderData: FlBorderData(show: false),

          extraLinesData: ExtraLinesData(
            verticalLines: [
              VerticalLine(
                x: splitX,
                color: Colors.white.withValues(alpha: .18),
                strokeWidth: 1,
                dashArray: [6, 5],
              ),
            ],
          ),

          betweenBarsData: [
            if (hasBand)
              BetweenBarsData(
                fromIndex: 0,
                toIndex: 1,
                color: AppColors.colorForecast.withValues(alpha: .12),
              ),
          ],

          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                interval: maxY / 4,
                getTitlesWidget: (value, _) => Text(
                  "${value.toStringAsFixed(1)}%",
                  style: AppTextStyles.chartAxis,
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: maxX / 5,
                reservedSize: 30,
                getTitlesWidget: (value, _) {
                  final idx = value.round();
                  String label = '';
                  if (idx < historicalSpots.length) {
                    final date = history[idx].date ?? '';
                    label = date.length >= 5 ? date.substring(5) : date;
                  } else {
                    final fi = idx - historicalSpots.length;
                    if (fi >= 0 && fi < forecast.length) {
                      final date = forecast[fi].date ?? '';
                      label = date.length >= 5 ? date.substring(5) : date;
                    }
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(label, style: AppTextStyles.chartLabel),
                  );
                },
              ),
            ),
          ),

          lineBarsData: [
            LineChartBarData(
              spots: upperSpots,
              isCurved: true,
              color: Colors.transparent,
              barWidth: 0,
              dotData: const FlDotData(show: false),
            ),
            LineChartBarData(
              spots: lowerSpots,
              isCurved: true,
              color: Colors.transparent,
              barWidth: 0,
              dotData: const FlDotData(show: false),
            ),
            LineChartBarData(
              isCurved: true,
              spots: historicalSpots,
              color: AppColors.colorPrimary,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.colorPrimary.withValues(alpha: .22),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            LineChartBarData(
              isCurved: true,
              dashArray: forecastSpots.isEmpty ? null : [6, 5],
              spots: forecastSpots,
              color: forecastSpots.isEmpty ? Colors.transparent : AppColors.colorForecast,
              barWidth: forecastSpots.isEmpty ? 0 : 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
            ),
          ],
        ),
      ),
    );
  }

  _ChartPoints _buildPoints() {
    final historicalSpots = <FlSpot>[];
    for (int i = 0; i < history.length; i++) {
      historicalSpots.add(FlSpot(i.toDouble(), history[i].ctr ?? 0));
    }

    final offset = history.length.toDouble();
    final forecastSpots = <FlSpot>[];
    final upperSpots = <FlSpot>[];
    final lowerSpots = <FlSpot>[];

    if (historicalSpots.isNotEmpty && forecast.isNotEmpty) {
      forecastSpots.add(historicalSpots.last);
      final lastY = historicalSpots.last.y;
      upperSpots.add(FlSpot(offset - 1, lastY));
      lowerSpots.add(FlSpot(offset - 1, lastY));
    }

    for (int i = 0; i < forecast.length; i++) {
      final x = offset + i;
      forecastSpots.add(FlSpot(x, forecast[i].predictedCtr ?? 0));
      upperSpots.add(FlSpot(x, forecast[i].upperBound ?? 0));
      lowerSpots.add(FlSpot(x, forecast[i].lowerBound ?? 0));
    }

    final allY = [
      ...historicalSpots.map((s) => s.y),
      ...forecastSpots.map((s) => s.y),
      ...upperSpots.map((s) => s.y),
    ];

    final maxY = allY.isEmpty ? 0.1 : (allY.reduce((a, b) => a > b ? a : b) * 1.3);
    final maxX = (historicalSpots.length + forecast.length - 1).toDouble();
    final splitX = offset > 0 ? offset - 1 : 0.0;

    return _ChartPoints(
      historicalSpots: historicalSpots,
      forecastSpots: forecastSpots,
      upperSpots: upperSpots,
      lowerSpots: lowerSpots,
      maxX: maxX < 1 ? 1 : maxX,
      maxY: maxY < 0.01 ? 0.1 : maxY,
      splitX: splitX,
    );
  }
}

class _ChartPoints {
  final List<FlSpot> historicalSpots;
  final List<FlSpot> forecastSpots;
  final List<FlSpot> upperSpots;
  final List<FlSpot> lowerSpots;
  final double maxX;
  final double maxY;
  final double splitX;

  _ChartPoints({
    required this.historicalSpots,
    required this.forecastSpots,
    required this.upperSpots,
    required this.lowerSpots,
    required this.maxX,
    required this.maxY,
    required this.splitX,
  });
}