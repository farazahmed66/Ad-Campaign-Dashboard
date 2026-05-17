sealed class CampaignListEvent {
  factory CampaignListEvent.getCampaignList() = GetCampaignList;
  factory CampaignListEvent.refresh() = Refresh;
  factory CampaignListEvent.setFilter(String filter) = SetFilter;
}

class GetCampaignList implements CampaignListEvent {
  const GetCampaignList();
}

class Refresh implements CampaignListEvent {
  const Refresh();
}

class SetFilter implements CampaignListEvent {
  final String filter;
  const SetFilter(this.filter);
}