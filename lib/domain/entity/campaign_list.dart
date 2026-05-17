class CampaignListResponse {
  List<Campaign>? campaigns;
  int? total;

  CampaignListResponse({this.campaigns, this.total});

  CampaignListResponse.fromJson(Map<String, dynamic> json) {
    if (json['campaigns'] != null) {
      campaigns = <Campaign>[];
      json['campaigns'].forEach((v) {
        campaigns!.add(Campaign.fromJson(v));
      });
    }
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (campaigns != null) {
      data['campaigns'] = campaigns!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    return data;
  }
}

class Campaign {
  String? id;
  String? name;
  String? status;
  String? objective;
  String? channel;
  int? budget;
  int? spend;
  int? impressions;
  int? clicks;
  String? startDate;
  String? endDate;
  String? currency;
  String? thumbnail;
  double? ctr;
  double? budgetUtilization;

  Campaign(
      {this.id,
        this.name,
        this.status,
        this.objective,
        this.channel,
        this.budget,
        this.spend,
        this.impressions,
        this.clicks,
        this.startDate,
        this.endDate,
        this.currency,
        this.thumbnail,
        this.ctr,
        this.budgetUtilization});

  Campaign.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
    objective = json['objective'];
    channel = json['channel'];
    budget = (json['budget'] as num?)?.toInt();
    spend = (json['spend'] as num?)?.toInt();
    impressions = (json['impressions'] as num?)?.toInt();
    clicks = (json['clicks'] as num?)?.toInt();
    startDate = json['start_date'];
    endDate = json['end_date'];
    currency = json['currency'];
    thumbnail = json['thumbnail'];
    ctr = (json['ctr'] as num?)?.toDouble();
    budgetUtilization = (json['budget_utilization'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['status'] = status;
    data['objective'] = objective;
    data['channel'] = channel;
    data['budget'] = budget;
    data['spend'] = spend;
    data['impressions'] = impressions;
    data['clicks'] = clicks;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['currency'] = currency;
    data['thumbnail'] = thumbnail;
    data['ctr'] = ctr;
    data['budget_utilization'] = budgetUtilization;
    return data;
  }
}
