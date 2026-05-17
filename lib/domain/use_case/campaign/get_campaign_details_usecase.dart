import '../../../core/result.dart';
import '../../entity/campaign_details.dart';
import '../../repository/campaign_repository.dart';

class GetCampaignDetailsUseCase {
  final CampaignRepository repository;

  GetCampaignDetailsUseCase(this.repository);

  Future<Result<CampaignDetailsResponse>> call({
    required String campaignId,
  }) async {
    return repository.getCampaignDetails(
      campaignId: campaignId,
    );
  }
}