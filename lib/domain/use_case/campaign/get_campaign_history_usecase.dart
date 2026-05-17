import '../../../core/result.dart';
import '../../entity/campaign_history.dart';
import '../../repository/campaign_repository.dart';

class GetCampaignHistoryUseCase {
  final CampaignRepository repository;

  GetCampaignHistoryUseCase(this.repository);

  Future<Result<CampaignHistoryResponse>> call({
    required String campaignId,
  }) async {
    return repository.getCampaignHistory(
      campaignId: campaignId,
    );
  }
}