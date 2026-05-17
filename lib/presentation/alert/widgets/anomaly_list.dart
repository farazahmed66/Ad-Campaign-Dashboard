import 'package:ad_campaign_performance_dashboard/domain/entity/anomaly.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/alert_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/alert_card_shell.dart';
import 'package:flutter/material.dart';

class AnomalyList extends StatelessWidget {
  final List<Anomaly> anomalies;

  const AnomalyList({super.key, required this.anomalies});

  @override
  Widget build(BuildContext context) {
    if (anomalies.isEmpty) {
      return const AlertCardShell(
        child: Row(
          children: [
            Icon(Icons.check_circle_outline, color: Colors.greenAccent, size: 32),
            SizedBox(width: 14),
            Expanded(
              child: Text(
                "No anomalies detected in the current snapshot",
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        for (int i = 0; i < anomalies.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          AlertCard.fromAnomaly(anomalies[i]),
        ],
      ],
    );
  }
}