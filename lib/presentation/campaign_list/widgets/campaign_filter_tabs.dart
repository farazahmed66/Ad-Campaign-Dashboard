import 'package:ad_campaign_performance_dashboard/custom_widget/app_selectable_chip.dart';
import 'package:flutter/material.dart';

class CampaignFilterTabs extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const CampaignFilterTabs({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          CampaignFilterChip(
            title: "All",
            selected: selected == "All",
            onTap: () => onSelect("All"),
          ),
          const SizedBox(width: 10),
          CampaignFilterChip(
            title: "Active",
            selected: selected == "Active",
            onTap: () => onSelect("Active"),
          ),
          const SizedBox(width: 10),
          CampaignFilterChip(
            title: "Paused",
            selected: selected == "Paused",
            onTap: () => onSelect("Paused"),
          ),
        ],
      ),
    );
  }
}

class CampaignFilterChip extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const CampaignFilterChip({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => AppSelectableChip(
        title: title,
        selected: selected,
        onTap: onTap,
        variant: AppChipVariant.pill,
      );
}
