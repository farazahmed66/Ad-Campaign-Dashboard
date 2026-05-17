import 'package:ad_campaign_performance_dashboard/domain/entity/anomaly.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_live_metrics.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/forecast.dart';
import 'package:dio/dio.dart';

import 'package:retrofit/retrofit.dart';

import '../../domain/entity/campaign_details.dart';
import '../../domain/entity/campaign_history.dart';
import '../../domain/entity/campaign_list.dart';
import '../../domain/entity/campaign_summary.dart';
import 'network_constant.dart';

part 'ad_campaign_api_service.g.dart';

@RestApi(baseUrl: NetworkConstant.baseUrl)
abstract class AdCampaignApiService {
  factory AdCampaignApiService(Dio dio, {String baseUrl}) = _AdCampaignApiService;

  @GET(NetworkConstant.getCampaignList)
  Future<CampaignListResponse> getCampaignList();

  @GET(NetworkConstant.getCampaignDetails)
  Future<CampaignDetailsResponse> getCampaignDetails(@Path("id") String campaignId);

  @GET(NetworkConstant.getCampaignHistory)
  Future<CampaignHistoryResponse> getCampaignHistory(@Path("id") String campaignId);

  @GET(NetworkConstant.getCampaignSummary)
  Future<CampaignSummaryResponse> getCampaignSummary({@Query("days") int? days});

  @GET(NetworkConstant.getCampaignLiveMetrics)
  Future<CampaignLiveMetricsResponse> getCampaignLiveMetrics();

  @POST(NetworkConstant.forecastCtr)
  Future<ForecastResponse> forecastCtr(@Body() Map<String, dynamic> body);

  @POST(NetworkConstant.detectAnomaly)
  Future<AnomalyResponse> detectAnomaly(@Body() Map<String, dynamic> body);
}
