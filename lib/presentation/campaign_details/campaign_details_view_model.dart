import 'dart:async';

import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_history.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_details_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_history_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/post_forecast_usecase.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/campaign_details_event.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/campaign_details_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CampaignDetailsViewModel extends StateNotifier<CampaignDetailsState> {
  CampaignDetailsViewModel(
    super.state,
    this._detailsUseCase,
    this._historyUseCase,
    this._forecastUseCase,
    this._campaignId,
  ) {
    onEvent(const LoadCampaignDetails());
  }

  final GetCampaignDetailsUseCase _detailsUseCase;
  final GetCampaignHistoryUseCase _historyUseCase;
  final ForecastCtrUseCase _forecastUseCase;
  final String _campaignId;

  Future<void> onEvent(CampaignDetailsEvent event) async {
    switch (event) {
      case LoadCampaignDetails():
      case RetryDetails():
        await _loadAll();
    }
  }

  Future<void> _loadAll() async {
    state = state.copyWith(
      detailsRes: Loading(),
      historyRes: Loading(),
      forecastRes: Loading(),
    );

    final detailsFuture = _detailsUseCase.call(campaignId: _campaignId);
    final historyFuture = _historyUseCase.call(campaignId: _campaignId);

    detailsFuture.then((r) => state = state.copyWith(detailsRes: r));

    final historyResult = await historyFuture;
    state = state.copyWith(historyRes: historyResult);

    if (historyResult case Success<CampaignHistoryResponse>(data: final historyData)) {
      final forecastResult = await _forecastUseCase.call(
        campaignId: _campaignId,
        history: historyData.history ?? [],
      );
      state = state.copyWith(forecastRes: forecastResult);
    } else {
      state = state.copyWith(forecastRes: Empty());
    }
  }
}
