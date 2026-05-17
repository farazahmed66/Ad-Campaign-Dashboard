class CampaignDetailsResponse {
  Campaign? campaign;

  CampaignDetailsResponse({this.campaign});

  CampaignDetailsResponse.fromJson(Map<String, dynamic> json) {
    campaign = json['campaign'] != null
        ? Campaign.fromJson(json['campaign'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (campaign != null) {
      data['campaign'] = campaign!.toJson();
    }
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
  int? conversions;
  double? costPerClick;
  double? costPerConversion;
  String? startDate;
  String? endDate;
  String? currency;
  TargetAudience? targetAudience;
  int? dailyBudget;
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
        this.conversions,
        this.costPerClick,
        this.costPerConversion,
        this.startDate,
        this.endDate,
        this.currency,
        this.targetAudience,
        this.dailyBudget,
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
    conversions = (json['conversions'] as num?)?.toInt();
    costPerClick = (json['cost_per_click'] as num?)?.toDouble();
    costPerConversion = (json['cost_per_conversion'] as num?)?.toDouble();
    startDate = json['start_date'];
    endDate = json['end_date'];
    currency = json['currency'];
    targetAudience = json['target_audience'] != null
        ? TargetAudience.fromJson(json['target_audience'])
        : null;
    dailyBudget = json['daily_budget'];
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
    data['conversions'] = conversions;
    data['cost_per_click'] = costPerClick;
    data['cost_per_conversion'] = costPerConversion;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['currency'] = currency;
    if (targetAudience != null) {
      data['target_audience'] = targetAudience!.toJson();
    }
    data['daily_budget'] = dailyBudget;
    data['ctr'] = ctr;
    data['budget_utilization'] = budgetUtilization;
    return data;
  }
}

class TargetAudience {
  String? ageRange;
  List<String>? regions;
  List<String>? interests;

  TargetAudience({this.ageRange, this.regions, this.interests});

  TargetAudience.fromJson(Map<String, dynamic> json) {
    ageRange = json['age_range'];
    regions = (json['regions'] as List?)?.cast<String>();
    interests = (json['interests'] as List?)?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['age_range'] = ageRange;
    data['regions'] = regions;
    data['interests'] = interests;
    return data;
  }
}
