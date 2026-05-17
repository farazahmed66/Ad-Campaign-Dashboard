import 'package:ad_campaign_performance_dashboard/custom_widget/app_card.dart';
import 'package:flutter/material.dart';

class SpendCard extends StatelessWidget {
  final Widget child;
  const SpendCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) => AppCard(hasShadow: true, child: child);
}
