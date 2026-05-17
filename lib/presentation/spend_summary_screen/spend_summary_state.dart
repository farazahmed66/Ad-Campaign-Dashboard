import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'spend_summary_state.freezed.dart';

@freezed
abstract class SpendSummaryState with _$SpendSummaryState {
  factory SpendSummaryState({
    required Result<CampaignSummaryResponse> summaryRes,
    @Default(7) int selectedDays,
  }) = _SpendSummaryState;
}