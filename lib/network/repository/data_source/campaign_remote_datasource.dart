import '../../../domain/entity/anomaly.dart';
import '../../../domain/entity/campaign_details.dart';
import '../../../domain/entity/campaign_history.dart';
import '../../../domain/entity/campaign_list.dart';
import '../../../domain/entity/campaign_live_metrics.dart';
import '../../../domain/entity/campaign_summary.dart';
import '../../../domain/entity/forecast.dart';

abstract class CampaignRemoteDataSource {
  Future<CampaignListResponse> getCampaignList();

  Future<CampaignDetailsResponse> getCampaignDetails({required String campaignId});

  Future<CampaignHistoryResponse> getCampaignHistory({required String campaignId});

  Future<CampaignSummaryResponse> getCampaignSummary({int? days});

  Future<CampaignLiveMetricsResponse> getCampaignLiveMetrics();

  Future<ForecastResponse> forecastCtr(Map<String, dynamic> body);

  Future<AnomalyResponse> detectAnomaly(Map<String, dynamic> body);
}