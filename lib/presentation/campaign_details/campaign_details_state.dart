import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_details.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_history.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/forecast.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign_details_state.freezed.dart';

@freezed
abstract class CampaignDetailsState with _$CampaignDetailsState {
  factory CampaignDetailsState({
    required Result<CampaignDetailsResponse> detailsRes,
    required Result<CampaignHistoryResponse> historyRes,
    required Result<ForecastResponse> forecastRes,
  }) = _CampaignDetailsState;
}