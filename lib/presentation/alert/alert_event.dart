sealed class AlertEvent {
  factory AlertEvent.startPolling() = StartPolling;
  factory AlertEvent.poll() = Poll;
  factory AlertEvent.retry() = RetryAlert;
  factory AlertEvent.stopPolling() = StopPolling;
}

class StartPolling implements AlertEvent {
  const StartPolling();
}

class Poll implements AlertEvent {
  const Poll();
}

class RetryAlert implements AlertEvent {
  const RetryAlert();
}

class StopPolling implements AlertEvent {
  const StopPolling();
}