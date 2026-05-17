import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/core/extensions.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_list.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/widgets/campaign_bottom_info.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/widgets/campaign_stat_box.dart';
import 'package:flutter/material.dart';

class CampaignCard extends StatelessWidget {
  final Campaign campaign;

  const CampaignCard({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    final isActive = campaign.status == "Active";

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: AppColors.colorPrimaryVariantSecondary,
        border: Border.all(color: Colors.white.withValues(alpha: .05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: AppColors.textSecondary.withValues(alpha: .15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.network(
                  campaign.thumbnail ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (context, e, stack) => const Icon(
                    Icons.campaign_outlined,
                    color: AppColors.textSecondary,
                    size: 22,
                  ),
                  loadingBuilder: (_, child, progress) => progress == null
                      ? child
                      : const Center(
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.colorPrimary,
                            ),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      campaign.name ?? "Campaign Name",
                      style: AppTextStyles.titleM.copyWith(height: 1.2),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.textSecondary.withValues(alpha: .15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        campaign.objective ?? "Objective",
                        style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: isActive
                          ? Colors.green.withValues(alpha: .15)
                          : Colors.orange.withValues(alpha: .15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 3,
                          backgroundColor:
                              isActive ? Colors.green : Colors.orange,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          campaign.status ?? "Status",
                          style: AppTextStyles.caption.copyWith(
                            color: isActive ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Icon(Icons.more_horiz, color: Colors.white70),
                ],
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            "Total spend",
            style: AppTextStyles.bodyS.copyWith(color: Colors.white.withValues(alpha: .55)),
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: (campaign.spend ?? 0).toCompact(),
                      style: AppTextStyles.cardTitle.copyWith(fontWeight: FontWeight.w700),
                    ),
                    TextSpan(
                      text: " / ${(campaign.budget ?? 0).toCompact()}",
                      style: AppTextStyles.body.copyWith(color: Colors.white.withValues(alpha: .5)),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                "${(campaign.budgetUtilization ?? 0).toStringAsFixed(1)}%",
                style:
                    TextStyle(color: Colors.white.withValues(alpha: .7)),
              ),
            ],
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              minHeight: 8,
              value: (campaign.budgetUtilization ?? 0) / 100,
              backgroundColor: Colors.white.withValues(alpha: .12),
              valueColor:
                  AlwaysStoppedAnimation<Color>(AppColors.textSecondary),
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: CampaignStatBox(
                  icon: Icons.remove_red_eye_outlined,
                  title: "Impressions",
                  value: (campaign.impressions ?? 0).toCompact(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CampaignStatBox(
                  icon: Icons.ads_click_outlined,
                  title: "Clicks",
                  value: (campaign.clicks ?? 0).toCompact(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CampaignStatBox(
                  icon: Icons.trending_up,
                  title: "CTR",
                  value: "${(campaign.ctr ?? 0).toStringAsFixed(2)}%",
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: CampaignBottomInfo(
                  icon: Icons.calendar_month_outlined,
                  title: "Start date",
                  value: campaign.startDate ?? "N/A",
                ),
              ),
              Expanded(
                child: CampaignBottomInfo(
                  icon: Icons.devices_outlined,
                  title: "Channel",
                  value: campaign.channel ?? "—",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}