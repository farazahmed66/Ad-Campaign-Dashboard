import '../../core/result.dart';
import '../entity/anomaly.dart';
import '../entity/campaign_details.dart';
import '../entity/campaign_history.dart';
import '../entity/campaign_list.dart';
import '../entity/campaign_live_metrics.dart';
import '../entity/campaign_summary.dart';
import '../entity/forecast.dart';

abstract class CampaignRepository {
  Future<Result<CampaignListResponse>> getCampaignList();

  Future<Result<CampaignDetailsResponse>> getCampaignDetails({
    required String campaignId,
  });

  Future<Result<CampaignHistoryResponse>> getCampaignHistory({
    required String campaignId,
  });

  Future<Result<CampaignSummaryResponse>> getCampaignSummary({int? days});

  Future<Result<CampaignLiveMetricsResponse>> getCampaignLiveMetrics();

  Future<Result<ForecastResponse>> forecastCtr({
    required String campaignId,
    required List<History> history,
  });

  Future<Result<AnomalyResponse>> detectAnomaly({
    required CampaignLiveMetricsResponse snapshot,
  });
}