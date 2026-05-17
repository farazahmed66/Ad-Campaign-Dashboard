import 'package:ad_campaign_performance_dashboard/custom_widget/app_screen_header.dart';
import 'package:flutter/material.dart';

class AlertHeader extends StatelessWidget {
  const AlertHeader({super.key});

  @override
  Widget build(BuildContext context) =>
      const AppScreenHeader(title: "Anomaly Alerts");
}
