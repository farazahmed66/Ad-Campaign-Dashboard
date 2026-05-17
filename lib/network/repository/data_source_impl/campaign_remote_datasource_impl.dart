import 'package:ad_campaign_performance_dashboard/domain/entity/anomaly.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_details.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_history.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_list.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_live_metrics.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_summary.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/forecast.dart';

import '../../api/ad_campaign_api_service.dart';
import '../data_source/campaign_remote_datasource.dart';

class CampaignRemoteDataSourceImpl implements CampaignRemoteDataSource {
  final AdCampaignApiService adCampaignApiService;

  CampaignRemoteDataSourceImpl(this.adCampaignApiService);

  @override
  Future<CampaignDetailsResponse> getCampaignDetails({required String campaignId}) async {
    return adCampaignApiService.getCampaignDetails(campaignId);
  }

  @override
  Future<CampaignHistoryResponse> getCampaignHistory({required String campaignId}) async {
    return adCampaignApiService.getCampaignHistory(campaignId);
  }

  @override
  Future<CampaignListResponse> getCampaignList() async {
    return adCampaignApiService.getCampaignList();
  }

  @override
  Future<CampaignLiveMetricsResponse> getCampaignLiveMetrics() async {
    return adCampaignApiService.getCampaignLiveMetrics();
  }

  @override
  Future<CampaignSummaryResponse> getCampaignSummary({int? days}) async {
    return adCampaignApiService.getCampaignSummary(days: days);
  }

  @override
  Future<ForecastResponse> forecastCtr(Map<String, dynamic> body) async {
    return adCampaignApiService.forecastCtr(body);
  }

  @override
  Future<AnomalyResponse> detectAnomaly(Map<String, dynamic> body) async {
    return adCampaignApiService.detectAnomaly(body);
  }
}