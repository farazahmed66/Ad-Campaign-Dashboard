sealed class CampaignDetailsEvent {
  factory CampaignDetailsEvent.load() = LoadCampaignDetails;
  factory CampaignDetailsEvent.retry() = RetryDetails;
}

class LoadCampaignDetails implements CampaignDetailsEvent {
  const LoadCampaignDetails();
}

class RetryDetails implements CampaignDetailsEvent {
  const RetryDetails();
}