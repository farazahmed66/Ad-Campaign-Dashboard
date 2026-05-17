import 'dart:math';

import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_summary.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/legend_item.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_card.dart';
import 'package:flutter/material.dart';

const _kChannelColors = [
  AppColors.colorChannel1,
  AppColors.colorChannel2,
  AppColors.colorChannel3,
  AppColors.colorChannel4,
  AppColors.colorChannel5,
];

class SpendChannelCard extends StatelessWidget {
  final Summary? summary;

  const SpendChannelCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final channels = List<ByChannel>.from(summary?.byChannel ?? [])
      ..sort((a, b) => (b.spend ?? 0).compareTo(a.spend ?? 0));

    final totalSpend = channels.fold<int>(0, (s, c) => s + (c.spend ?? 0));
    double pct(ByChannel c) => totalSpend > 0 ? (c.spend ?? 0) / totalSpend : 0.0;

    final fractions = [for (final c in channels) pct(c)];
    final colors = [
      for (int i = 0; i < channels.length; i++) _kChannelColors[i % _kChannelColors.length],
    ];

    return SpendCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Spend by Channel", style: AppTextStyles.cardTitle),
          const SizedBox(height: 24),
          Row(
            children: [
              SizedBox(
                height: 120,
                width: 120,
                child: CustomPaint(
                  painter: _DonutPainter(fractions: fractions, colors: colors),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [
                    for (int i = 0; i < channels.length; i++) ...[
                      if (i > 0) const Divider(color: AppColors.colorDivider),
                      LegendItem(
                        color: _kChannelColors[i % _kChannelColors.length],
                        title: channels[i].channel ?? "Channel ${i + 1}",
                        value: "${(pct(channels[i]) * 100).toStringAsFixed(0)}%",
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<double> fractions;
  final List<Color> colors;

  const _DonutPainter({required this.fractions, required this.colors});

  static const double _strokeWidth = 18;
  static const double _gap = 0.05; // radians between segments

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - _strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    if (fractions.isEmpty) {
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = _strokeWidth
          ..color = AppColors.colorDivider,
      );
      return;
    }

    double startAngle = -pi / 2;

    for (int i = 0; i < fractions.length; i++) {
      if (fractions[i] <= 0) continue;
      final sweep = fractions[i] * 2 * pi - _gap;
      if (sweep <= 0) continue;

      canvas.drawArc(
        rect,
        startAngle,
        sweep,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = _strokeWidth
          ..strokeCap = StrokeCap.round
          ..color = colors[i],
      );

      startAngle += fractions[i] * 2 * pi;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) =>
      old.fractions != fractions || old.colors != colors;
}
