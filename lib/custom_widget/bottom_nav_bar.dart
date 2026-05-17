import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/bootm_nav_type.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constant/screen_path.dart';

class BottomNavBar extends StatelessWidget {
  final BottomNavType current;

  const BottomNavBar({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: const BoxDecoration(color: AppColors.colorDrawerBg),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.campaign_outlined,
              title: "Campaigns",
              active: current == BottomNavType.campaigns,
              onTap: () =>
                  GoRouter.of(context).go(ScreenPath.campaignListScreenPath),
            ),
            _NavItem(
              icon: Icons.bar_chart_outlined,
              title: "Spend Summary",
              active: current == BottomNavType.spendSummary,
              onTap: () =>
                  GoRouter.of(context).go(ScreenPath.spendSummaryScreenPath),
            ),
            _NavItem(
              icon: Icons.notifications_none,
              title: "Alerts",
              active: current == BottomNavType.alerts,
              onTap: () => GoRouter.of(context).go(ScreenPath.alertScreenPath),
            ),
            _NavItem(
              icon: Icons.person_outline,
              title: "Profile",
              active: current == BottomNavType.profile,
              onTap: () => GoRouter.of(context).go(ScreenPath.profileScreenPath),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool active;
  final VoidCallback? onTap;

  const _NavItem({
    required this.icon,
    required this.title,
    this.active = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = active
        ? AppColors.colorPrimary
        : Colors.white.withValues(alpha: .65);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 6),
          Text(title, style: AppTextStyles.caption.copyWith(color: color)),
        ],
      ),
    );
  }
}
