import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/result.dart';
import '../../domain/entity/campaign_list.dart';

part 'campaign_list_state.freezed.dart';

@freezed
abstract class CampaignListState with _$CampaignListState {
  factory CampaignListState({
    required Result<CampaignListResponse> campaignListRes,
    @Default('All') String selectedFilter,
  }) = _CampaignListState;
}