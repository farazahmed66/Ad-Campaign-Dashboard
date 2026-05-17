class CampaignHistoryResponse {
  String? campaignId;
  int? dataPoints;
  List<History>? history;

  CampaignHistoryResponse({this.campaignId, this.dataPoints, this.history});

  CampaignHistoryResponse.fromJson(Map<String, dynamic> json) {
    campaignId = json['campaign_id'];
    dataPoints = json['data_points'];
    if (json['history'] != null) {
      history = <History>[];
      json['history'].forEach((v) {
        history!.add(History.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['campaign_id'] = campaignId;
    data['data_points'] = dataPoints;
    if (history != null) {
      data['history'] = history!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class History {
  String? date;
  int? impressions;
  int? clicks;
  double? ctr;

  History({this.date, this.impressions, this.clicks, this.ctr});

  History.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    impressions = json['impressions'];
    clicks = json['clicks'];
    ctr = (json['ctr'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['impressions'] = impressions;
    data['clicks'] = clicks;
    data['ctr'] = ctr;
    return data;
  }
}
