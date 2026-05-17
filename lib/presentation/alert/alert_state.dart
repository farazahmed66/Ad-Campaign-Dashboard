import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/anomaly.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_live_metrics.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert_state.freezed.dart';

@freezed
abstract class AlertState with _$AlertState {
  factory AlertState({
    required Result<CampaignLiveMetricsResponse> liveMetricsRes,
    required Result<AnomalyResponse> anomalyRes,
  }) = _AlertState;
}