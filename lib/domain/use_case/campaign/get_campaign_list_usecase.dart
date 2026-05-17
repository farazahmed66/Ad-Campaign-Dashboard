import '../../../core/result.dart';
import '../../entity/campaign_list.dart';
import '../../repository/campaign_repository.dart';

class GetCampaignListUseCase {
  final CampaignRepository repository;

  GetCampaignListUseCase(this.repository);

  Future<Result<CampaignListResponse>> call() async {
    return repository.getCampaignList();
  }
}