sealed class SpendSummaryEvent {
  factory SpendSummaryEvent.load() = LoadSummary;
  factory SpendSummaryEvent.changeDateRange(int days) = ChangeDateRange;
  factory SpendSummaryEvent.retry() = RetrySummary;
}

class LoadSummary implements SpendSummaryEvent {
  const LoadSummary();
}

class ChangeDateRange implements SpendSummaryEvent {
  final int days;
  const ChangeDateRange(this.days);
}

class RetrySummary implements SpendSummaryEvent {
  const RetrySummary();
}