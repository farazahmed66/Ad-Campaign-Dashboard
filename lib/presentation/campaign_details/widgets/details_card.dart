import 'package:ad_campaign_performance_dashboard/custom_widget/app_card.dart';
import 'package:flutter/material.dart';

class DetailsCard extends StatelessWidget {
  final Widget child;
  const DetailsCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) => AppCard(child: child);
}
