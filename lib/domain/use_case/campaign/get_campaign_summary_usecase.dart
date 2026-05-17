import '../../../core/result.dart';
import '../../entity/campaign_summary.dart';
import '../../repository/campaign_repository.dart';

class GetCampaignSummaryUseCase {
  final CampaignRepository repository;

  GetCampaignSummaryUseCase(this.repository);

  Future<Result<CampaignSummaryResponse>> call({int? days}) async {
    return repository.getCampaignSummary(days: days);
  }
}