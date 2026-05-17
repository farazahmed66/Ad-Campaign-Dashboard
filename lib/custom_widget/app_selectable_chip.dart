import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:flutter/material.dart';

enum AppChipVariant { outlined, pill }

class AppSelectableChip extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;
  final AppChipVariant variant;

  const AppSelectableChip({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.variant = AppChipVariant.outlined,
  });

  @override
  Widget build(BuildContext context) {
    final isPill = variant == AppChipVariant.pill;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: isPill ? null : 36,
        alignment: isPill ? null : Alignment.center,
        padding: isPill
            ? const EdgeInsets.symmetric(horizontal: 28, vertical: 8)
            : null,
        decoration: BoxDecoration(
          color: selected
              ? AppColors.colorPrimary.withValues(alpha: isPill ? .15 : .12)
              : (isPill ? AppColors.colorChipBg : AppColors.colorCardAlt),
          borderRadius: BorderRadius.circular(isPill ? 18 : 8),
          border: Border.all(
            color: selected
                ? (isPill
                    ? AppColors.colorPrimary.withValues(alpha: .4)
                    : AppColors.colorPrimary)
                : (isPill ? Colors.transparent : AppColors.colorBorderMuted),
          ),
        ),
        child: Text(
          title,
          style: AppTextStyles.bodyS.copyWith(
            color: selected
                ? AppColors.colorPrimary
                : (isPill
                    ? Colors.white.withValues(alpha: .5)
                    : AppColors.textSecondary),
            fontWeight: selected
                ? (isPill ? FontWeight.w600 : FontWeight.w500)
                : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
