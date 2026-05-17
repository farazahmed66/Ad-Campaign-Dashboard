import 'package:ad_campaign_performance_dashboard/core/notification_service.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/detect_anomaly_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_details_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_history_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_list_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_live_metrics_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_summary_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/post_forecast_usecase.dart';
import 'package:ad_campaign_performance_dashboard/network/repository/campaign_repository_impl.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/alert_state.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/alert_view_model.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/campaign_details_state.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_details/campaign_details_view_model.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/campaign_list_state.dart';
import 'package:ad_campaign_performance_dashboard/presentation/campaign_list/campaign_list_view_model.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/spend_summary_state.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/spend_summary_view_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/dio_interceptor.dart';
import '../core/result.dart';
import '../network/api/ad_campaign_api_service.dart';
import '../network/repository/data_source_impl/campaign_remote_datasource_impl.dart';

// ---------------------------------------------------------------------------
// Notifications
// ---------------------------------------------------------------------------

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

final notificationsEnabledProvider = StateProvider<bool>((ref) {
  return ref.watch(notificationServiceProvider).isEnabled;
});

// ---------------------------------------------------------------------------
// Network
// ---------------------------------------------------------------------------

final adCampaignApiService = Provider((_) {
  final dio = Dio(
    BaseOptions(headers: {'Accept': "application/json", 'lang': "en"}),
  );
  dio.interceptors.add(dioLoggingInterceptor);
  dio.interceptors.add(dioInterceptor);
  return AdCampaignApiService(dio);
});

final campaignRemoteDataSourceProvider = Provider((ref) {
  return CampaignRemoteDataSourceImpl(ref.watch(adCampaignApiService));
});

final campaignRepositoryProvider = Provider((ref) {
  return CampaignRepositoryImpl(ref.watch(campaignRemoteDataSourceProvider));
});

// ---------------------------------------------------------------------------
// Use cases
// ---------------------------------------------------------------------------

final getCampaignListUseCaseProvider = Provider((ref) {
  return GetCampaignListUseCase(ref.watch(campaignRepositoryProvider));
});

final getCampaignSummaryUseCaseProvider = Provider((ref) {
  return GetCampaignSummaryUseCase(ref.watch(campaignRepositoryProvider));
});

final getCampaignLiveMetricsUseCaseProvider = Provider((ref) {
  return GetCampaignLiveMetricsUseCase(ref.watch(campaignRepositoryProvider));
});

final getCampaignDetailsUseCaseProvider = Provider((ref) {
  return GetCampaignDetailsUseCase(ref.watch(campaignRepositoryProvider));
});

final getCampaignHistoryUseCaseProvider = Provider((ref) {
  return GetCampaignHistoryUseCase(ref.watch(campaignRepositoryProvider));
});

final forecastCtrUseCaseProvider = Provider((ref) {
  return ForecastCtrUseCase(ref.watch(campaignRepositoryProvider));
});

final detectAnomalyUseCaseProvider = Provider((ref) {
  return DetectAnomalyUseCase(ref.watch(campaignRepositoryProvider));
});


// ---------------------------------------------------------------------------
// View model providers
// ---------------------------------------------------------------------------

final campaignListViewModelProvider =
    StateNotifierProvider<CampaignListViewModel, CampaignListState>((ref) {
  return CampaignListViewModel(
    CampaignListState(campaignListRes: Empty()),
    ref.watch(getCampaignListUseCaseProvider),
  );
});

final spendSummaryViewModelProvider =
    StateNotifierProvider<SpendSummaryViewModel, SpendSummaryState>((ref) {
  return SpendSummaryViewModel(
    SpendSummaryState(summaryRes: Empty()),
    ref.watch(getCampaignSummaryUseCaseProvider),
  );
});

final alertViewModelProvider =
    StateNotifierProvider.autoDispose<AlertViewModel, AlertState>((ref) {
  return AlertViewModel(
    AlertState(liveMetricsRes: Empty(), anomalyRes: Empty()),
    ref.watch(getCampaignLiveMetricsUseCaseProvider),
    ref.watch(detectAnomalyUseCaseProvider),
    ref.watch(notificationServiceProvider),
  );
});

final campaignDetailsViewModelProvider = StateNotifierProvider.family<
    CampaignDetailsViewModel, CampaignDetailsState, String>((ref, campaignId) {
  return CampaignDetailsViewModel(
    CampaignDetailsState(
      detailsRes: Empty(),
      historyRes: Empty(),
      forecastRes: Empty(),
    ),
    ref.watch(getCampaignDetailsUseCaseProvider),
    ref.watch(getCampaignHistoryUseCaseProvider),
    ref.watch(forecastCtrUseCaseProvider),
    campaignId,
  );
});