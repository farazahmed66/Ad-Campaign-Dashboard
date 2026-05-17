import 'package:ad_campaign_performance_dashboard/core/result.dart';
import 'package:ad_campaign_performance_dashboard/domain/use_case/campaign/get_campaign_summary_usecase.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/spend_summary_event.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/spend_summary_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SpendSummaryViewModel extends StateNotifier<SpendSummaryState> {
  SpendSummaryViewModel(super.state, this._useCase) {
    onEvent(const LoadSummary());
  }

  final GetCampaignSummaryUseCase _useCase;

  Future<void> onEvent(SpendSummaryEvent event) async {
    switch (event) {
      case LoadSummary():
      case RetrySummary():
        await _loadSummary();
      case ChangeDateRange(days: final d):
        await _changeDateRange(d);
    }
  }

  Future<void> _changeDateRange(int days) async {
    state = state.copyWith(selectedDays: days);
    await _loadSummary();
  }

  Future<void> _loadSummary() async {
    state = state.copyWith(summaryRes: Loading());
    final result = await _useCase.call(days: state.selectedDays);
    state = state.copyWith(summaryRes: result);
  }
}
