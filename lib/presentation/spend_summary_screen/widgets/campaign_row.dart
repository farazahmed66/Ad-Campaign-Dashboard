import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:flutter/material.dart';

class CampaignRow extends StatelessWidget {
  final String index;
  final String title;
  final String ctr;
  final String spend;

  const CampaignRow({
    super.key,
    required this.index,
    required this.title,
    required this.ctr,
    required this.spend,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            height: 22,
            width: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.colorPrimary.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              index,
              style: AppTextStyles.bodyS.copyWith(
                color: AppColors.colorPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: AppTextStyles.body)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Text(
                    ctr,
                    style: AppTextStyles.bodyS.copyWith(
                      color: Colors.greenAccent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Icon(Icons.north_east, size: 14, color: Colors.greenAccent),
                ],
              ),
              Text(
                spend,
                style: AppTextStyles.tiny.copyWith(color: Colors.white.withValues(alpha: .5)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}