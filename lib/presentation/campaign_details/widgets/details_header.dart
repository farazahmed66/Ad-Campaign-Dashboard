import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_details.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/widgets/status_tag.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetailsHeader extends StatelessWidget {
  final Campaign? campaign;

  const DetailsHeader({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: Row(
        children: [
          GestureDetector(
            onTap: () => GoRouter.of(context).pop(),
            child: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  campaign?.name ?? "Campaign Details",
                  style: AppTextStyles.pageTitle,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (campaign?.status != null)
                      StatusTag(
                        title: campaign!.status!,
                        color: campaign!.status == "Active"
                            ? Colors.green
                            : Colors.orange,
                      ),
                    if (campaign?.status != null && campaign?.objective != null)
                      const SizedBox(width: 8),
                    if (campaign?.objective != null)
                      StatusTag(
                        title: campaign!.objective!,
                        color: AppColors.colorPrimary,
                      ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: .08)),
            ),
            child: const Icon(
              Icons.calendar_month_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
