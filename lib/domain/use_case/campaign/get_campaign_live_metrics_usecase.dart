import '../../../core/result.dart';
import '../../entity/campaign_live_metrics.dart';
import '../../repository/campaign_repository.dart';

class GetCampaignLiveMetricsUseCase {
  final CampaignRepository repository;

  GetCampaignLiveMetricsUseCase(this.repository);

  Future<Result<CampaignLiveMetricsResponse>> call() async {
    return repository.getCampaignLiveMetrics();
  }
}