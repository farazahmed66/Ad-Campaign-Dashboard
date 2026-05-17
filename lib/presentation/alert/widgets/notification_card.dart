import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/custom_widget/app_icon_box.dart';
import 'package:ad_campaign_performance_dashboard/di/riverpod_setup.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/widgets/alert_card_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationCard extends ConsumerWidget {
  const NotificationCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(notificationsEnabledProvider);

    return AlertCardShell(
      child: Row(
        children: [
          const AppIconBox(
            icon: Icons.notifications_active_outlined,
            color: AppColors.colorPrimary,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Enable Push Notifications",
                    style: AppTextStyles.bodyStrong),
                SizedBox(height: 4),
                Text("Get notified instantly for anomalies",
                    style: AppTextStyles.bodyS),
              ],
            ),
          ),
          Switch(
            value: enabled,
            onChanged: (value) {
              ref.read(notificationServiceProvider).setEnabled(value);
              ref.read(notificationsEnabledProvider.notifier).state = value;
            },
            activeThumbColor: AppColors.colorPrimary,
          ),
        ],
      ),
    );
  }
}
