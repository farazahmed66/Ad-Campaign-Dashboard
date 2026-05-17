import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_list_usecase.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/campaign_list_event.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/campaign_list_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/result.dart';

class CampaignListViewModel extends StateNotifier<CampaignListState> {
  CampaignListViewModel(super.state, this._getCampaignListUseCase) {
    onEvent(const GetCampaignList());
  }

  final GetCampaignListUseCase _getCampaignListUseCase;

  Future<void> onEvent(CampaignListEvent event) async {
    switch (event) {
      case GetCampaignList():
      case Refresh():
        await _fetchCampaignList();
      case SetFilter(filter: final f):
        _applyFilter(f);
    }
  }

  void _applyFilter(String filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  Future<void> _fetchCampaignList() async {
    state = state.copyWith(campaignListRes: Loading());
    final result = await _getCampaignListUseCase.call();
    state = state.copyWith(campaignListRes: result);
  }
}
