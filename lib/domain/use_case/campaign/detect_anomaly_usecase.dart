import '../../../core/result.dart';
import '../../entity/anomaly.dart';
import '../../entity/campaign_live_metrics.dart';
import '../../repository/campaign_repository.dart';

class DetectAnomalyUseCase {
  final CampaignRepository repository;

  DetectAnomalyUseCase(this.repository);

  Future<Result<AnomalyResponse>> call({
    required CampaignLiveMetricsResponse snapshot,
  }) async {
    return repository.detectAnomaly(snapshot: snapshot);
  }
}