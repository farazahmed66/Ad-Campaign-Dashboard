import '../../../core/result.dart';
import '../../entity/campaign_history.dart';
import '../../entity/forecast.dart';
import '../../repository/campaign_repository.dart';

class ForecastCtrUseCase {
  final CampaignRepository repository;

  ForecastCtrUseCase(this.repository);

  Future<Result<ForecastResponse>> call({
    required String campaignId,
    required List<History> history,
  }) async {
    return repository.forecastCtr(
      campaignId: campaignId,
      history: history,
    );
  }
}