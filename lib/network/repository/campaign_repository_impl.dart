import 'package:ad_campaign_performance_dashboard/domain/entity/anomaly.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_details.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_history.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_list.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_live_metrics.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_summary.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/forecast.dart';
import 'package:dio/dio.dart';

import '../../core/error_handler.dart';
import '../../core/result.dart';
import '../../domain/repository/campaign_repository.dart';
import 'data_source/campaign_remote_datasource.dart';

class CampaignRepositoryImpl implements CampaignRepository {
  final CampaignRemoteDataSource campaignRemoteDataSource;

  CampaignRepositoryImpl(this.campaignRemoteDataSource);

  @override
  Future<Result<CampaignDetailsResponse>> getCampaignDetails({required String campaignId}) async {
    try {
      final response = await campaignRemoteDataSource.getCampaignDetails(campaignId: campaignId);
      return Result.success(data: response);
    } on DioException catch (e) {
      return Result.failure(message: ErrorHandler.getMessage(e), exception: e);
    } on Exception catch (e) {
      return Result.failure(message: e.toString(), exception: e);
    }
  }

  @override
  Future<Result<CampaignHistoryResponse>> getCampaignHistory({required String campaignId}) async {
    try {
      final response = await campaignRemoteDataSource.getCampaignHistory(campaignId: campaignId);
      return Result.success(data: response);
    } on DioException catch (e) {
      return Result.failure(message: ErrorHandler.getMessage(e), exception: e);
    } on Exception catch (e) {
      return Result.failure(message: e.toString(), exception: e);
    }
  }

  @override
  Future<Result<CampaignListResponse>> getCampaignList() async {
    try {
      final response = await campaignRemoteDataSource.getCampaignList();
      return Result.success(data: response);
    } on DioException catch (e) {
      return Result.failure(message: ErrorHandler.getMessage(e), exception: e);
    } on Exception catch (e) {
      return Result.failure(message: e.toString(), exception: e);
    }
  }

  @override
  Future<Result<CampaignLiveMetricsResponse>> getCampaignLiveMetrics() async {
    try {
      final response = await campaignRemoteDataSource.getCampaignLiveMetrics();
      return Result.success(data: response);
    } on DioException catch (e) {
      return Result.failure(message: ErrorHandler.getMessage(e), exception: e);
    } on Exception catch (e) {
      return Result.failure(message: e.toString(), exception: e);
    }
  }

  @override
  Future<Result<CampaignSummaryResponse>> getCampaignSummary({int? days}) async {
    try {
      final response = await campaignRemoteDataSource.getCampaignSummary(days: days);
      return Result.success(data: response);
    } on DioException catch (e) {
      return Result.failure(message: ErrorHandler.getMessage(e), exception: e);
    } on Exception catch (e) {
      return Result.failure(message: e.toString(), exception: e);
    }
  }

  @override
  Future<Result<ForecastResponse>> forecastCtr({
    required String campaignId,
    required List<History> history,
  }) async {
    try {
      final body = {
        'campaign_id': campaignId,
        'history': history.map((h) => {'date': h.date, 'ctr': h.ctr}).toList(),
        'horizon_days': 7,
      };
      final response = await campaignRemoteDataSource.forecastCtr(body);
      return Result.success(data: response);
    } on DioException catch (e) {
      return Result.failure(message: ErrorHandler.getMessage(e), exception: e);
    } on Exception catch (e) {
      return Result.failure(message: e.toString(), exception: e);
    }
  }

  @override
  Future<Result<AnomalyResponse>> detectAnomaly({
    required CampaignLiveMetricsResponse snapshot,
  }) async {
    try {
      final body = snapshot.toJson();
      final response = await campaignRemoteDataSource.detectAnomaly(body);
      return Result.success(data: response);
    } on DioException catch (e) {
      return Result.failure(message: ErrorHandler.getMessage(e), exception: e);
    } on Exception catch (e) {
      return Result.failure(message: e.toString(), exception: e);
    }
  }
}