class CampaignLiveMetricsResponse {
  String? timestamp;
  List<Campaigns>? campaigns;

  CampaignLiveMetricsResponse({this.timestamp, this.campaigns});

  CampaignLiveMetricsResponse.fromJson(Map<String, dynamic> json) {
    timestamp = json['timestamp'];
    if (json['campaigns'] != null) {
      campaigns = <Campaigns>[];
      json['campaigns'].forEach((v) {
        campaigns!.add(Campaigns.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['timestamp'] = timestamp;
    if (campaigns != null) {
      data['campaigns'] = campaigns!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Campaigns {
  String? id;
  int? impressionsLastHour;
  int? clicksLastHour;
  double? spendLastHour;
  double? ctrLastHour;

  Campaigns(
      {this.id,
        this.impressionsLastHour,
        this.clicksLastHour,
        this.spendLastHour,
        this.ctrLastHour});

  Campaigns.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    impressionsLastHour = json['impressions_last_hour'];
    clicksLastHour = json['clicks_last_hour'];
    spendLastHour = (json['spend_last_hour'] as num?)?.toDouble();
    ctrLastHour = (json['ctr_last_hour'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['impressions_last_hour'] = impressionsLastHour;
    data['clicks_last_hour'] = clicksLastHour;
    data['spend_last_hour'] = spendLastHour;
    data['ctr_last_hour'] = ctrLastHour;
    return data;
  }
}
