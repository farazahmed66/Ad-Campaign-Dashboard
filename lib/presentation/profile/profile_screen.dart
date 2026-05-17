import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_screen_header.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorPrimarySecondary,
      body: SafeArea(
        child: Column(
          children: [
            const AppScreenHeader(title: "Profile"),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.colorPrimary.withValues(alpha: .12),
                        border: Border.all(
                          color: AppColors.colorPrimary.withValues(alpha: .3),
                          width: 1.5,
                        ),
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: AppColors.colorPrimary,
                        size: 34,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text("Coming Soon", style: AppTextStyles.titleM),
                    const SizedBox(height: 8),
                    const Text(
                      "Profile management will be available\nin a future update.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyS,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
