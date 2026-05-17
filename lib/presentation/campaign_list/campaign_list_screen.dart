import 'package:ad_campaign_performance_dashboard/core/app_color.dart';
import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/di/riverpod_setup.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_list.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/campaign_list_event.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/widgets/campaign_card.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/widgets/campaign_filter_tabs.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/widgets/campaign_list_header.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/widgets/campaign_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constant/screen_path.dart';

class CampaignListScreen extends ConsumerWidget {
  const CampaignListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(campaignListViewModelProvider);
    final vm = ref.read(campaignListViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.colorPrimarySecondary,
      body: SafeArea(
        child: Column(
          children: [
            const CampaignListHeader(),
            const SizedBox(height: 16),
            const CampaignSearchBar(),
            const SizedBox(height: 14),
            CampaignFilterTabs(
              selected: state.selectedFilter,
              onSelect: (f) => vm.onEvent(SetFilter(f)),
            ),
            const SizedBox(height: 16),

            switch (state.campaignListRes) {
              Success<CampaignListResponse>(data: final data) => Expanded(
                  child: RefreshIndicator(
                    color: AppColors.colorPrimary,
                    backgroundColor: AppColors.colorPrimaryVariantSecondary,
                    onRefresh: () => vm.onEvent(const Refresh()),
                    child: Builder(builder: (context) {
                      final all = data.campaigns ?? [];
                      final filtered = state.selectedFilter == 'All'
                          ? all
                          : all
                              .where((c) => c.status == state.selectedFilter)
                              .toList();

                      if (filtered.isEmpty) {
                        return ListView(
                          children: const [
                            SizedBox(height: 80),
                            Center(
                              child: Text(
                                "No campaigns found.",
                                style: TextStyle(color: Colors.white54),
                              ),
                            ),
                          ],
                        );
                      }

                      return ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () => GoRouter.of(context).push(
                              ScreenPath.campaignDetails(
                                filtered[index].id ?? '',
                              ),
                            ),
                            child: CampaignCard(campaign: filtered[index]),
                          );
                        },
                      );
                    }),
                  ),
                ),
              Failure<CampaignListResponse>(message: final message) => Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline,
                            color: AppColors.colorError, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          message,
                          style: const TextStyle(color: Colors.white70),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: () => vm.onEvent(const Refresh()),
                          child: const Text(
                            "Retry",
                            style: TextStyle(
                              color: AppColors.colorPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              Loading<CampaignListResponse>() => const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.colorPrimary,
                    ),
                  ),
                ),
              Empty<CampaignListResponse>() => const Expanded(
                  child: Center(
                    child: Text(
                      "No campaigns found.",
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
                ),
            },
          ],
        ),
      ),
    );
  }
}