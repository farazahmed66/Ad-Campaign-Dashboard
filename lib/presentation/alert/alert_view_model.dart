import 'dart:async';

import 'package:ad_campaign_performance_dashboard/core/notification_service.dart';
import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/domain/entity/campaign_live_metrics.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/detect_anomaly_usecase.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_live_metrics_usecase.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/alert_event.dart';
import 'package:ad_campaign_performance_dashboard/presentation/alert/alert_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AlertViewModel extends StateNotifier<AlertState> {
  AlertViewModel(
    super.state,
    this._metricsUseCase,
    this._anomalyUseCase,
    this._notifications,
  ) {
    onEvent(const StartPolling());
  }

  final GetCampaignLiveMetricsUseCase _metricsUseCase;
  final DetectAnomalyUseCase _anomalyUseCase;
  final NotificationService _notifications;
  Timer? _timer;

  int _previousAnomalyCount = 0;

  Future<void> onEvent(AlertEvent event) async {
    switch (event) {
      case StartPolling():
        await _poll();
        _timer?.cancel();
        _timer = Timer.periodic(const Duration(seconds: 30), (_) => _poll());
      case Poll():
      case RetryAlert():
        await _poll();
      case StopPolling():
        _timer?.cancel();
        _timer = null;
    }
  }

  Future<void> _poll() async {
    final metricsResult = await _metricsUseCase.call();
    state = state.copyWith(liveMetricsRes: metricsResult);

    if (metricsResult
        case Success<CampaignLiveMetricsResponse>(data: final snapshot)) {
      final anomalyResult = await _anomalyUseCase.call(snapshot: snapshot);
      state = state.copyWith(anomalyRes: anomalyResult);

      if (anomalyResult case Success(data: final anomalyData)) {
        final count = anomalyData.anomalies?.length ?? 0;
        if (count > _previousAnomalyCount) {
          await _notifications.showAnomalyAlert(count - _previousAnomalyCount);
        }
        _previousAnomalyCount = count;
      }
    } else {
      state = state.copyWith(anomalyRes: Empty());
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
