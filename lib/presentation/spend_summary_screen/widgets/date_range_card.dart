import 'package:ad_campaign_performance_dashboard/core/app_text_styles.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/date_chip.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/widgets/spend_card.dart';
import 'package:flutter/material.dart';

class DateRangeCard extends StatelessWidget {
  final int selectedDays;
  final ValueChanged<int> onDaysChanged;

  const DateRangeCard({
    super.key,
    required this.selectedDays,
    required this.onDaysChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SpendCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Date Range", style: AppTextStyles.cardTitle),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: DateChip(
                  title: "Last 7 Days",
                  selected: selectedDays == 7,
                  onTap: () => onDaysChanged(7),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DateChip(
                  title: "Last 14 Days",
                  selected: selectedDays == 14,
                  onTap: () => onDaysChanged(14),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DateChip(
                  title: "Last 30 Days",
                  selected: selectedDays == 30,
                  onTap: () => onDaysChanged(30),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}