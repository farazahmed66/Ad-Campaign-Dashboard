import 'package:ad_campaign_performance_dashboard/constant/screen_path.dart';
import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/bootm_nav_type.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  BottomNavType _tabFromLocation(String location) => switch (location) {
    ScreenPath.campaignListScreenPath => BottomNavType.campaigns,
    ScreenPath.spendSummaryScreenPath => BottomNavType.spendSummary,
    ScreenPath.alertScreenPath => BottomNavType.alerts,
    ScreenPath.profileScreenPath => BottomNavType.profile,
    _ => BottomNavType.campaigns,
  };

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    return Scaffold(
      backgroundColor: AppColors.colorPrimarySecondary,
      bottomNavigationBar: BottomNavBar(current: _tabFromLocation(location)),
      body: child,
    );
  }
}
