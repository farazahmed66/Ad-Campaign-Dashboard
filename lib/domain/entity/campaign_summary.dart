class CampaignSummaryResponse {
  String? range;
  Summary? summary;

  CampaignSummaryResponse({this.range, this.summary});

  CampaignSummaryResponse.fromJson(Map<String, dynamic> json) {
    range = json['range'];
    summary =
    json['summary'] != null ? Summary.fromJson(json['summary']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['range'] = range;
    if (summary != null) {
      data['summary'] = summary!.toJson();
    }
    return data;
  }
}

class Summary {
  int? totalSpend;
  int? totalImpressions;
  int? totalClicks;
  double? overallCtr;
  List<ByChannel>? byChannel;
  List<TopCampaigns>? topCampaigns;

  Summary(
      {this.totalSpend,
        this.totalImpressions,
        this.totalClicks,
        this.overallCtr,
        this.byChannel,
        this.topCampaigns});

  Summary.fromJson(Map<String, dynamic> json) {
    totalSpend = (json['total_spend'] as num?)?.toInt();
    totalImpressions = (json['total_impressions'] as num?)?.toInt();
    totalClicks = (json['total_clicks'] as num?)?.toInt();
    overallCtr = (json['overall_ctr'] as num?)?.toDouble();
    if (json['by_channel'] != null) {
      byChannel = <ByChannel>[];
      json['by_channel'].forEach((v) {
        byChannel!.add(ByChannel.fromJson(v));
      });
    }
    if (json['top_campaigns'] != null) {
      topCampaigns = <TopCampaigns>[];
      json['top_campaigns'].forEach((v) {
        topCampaigns!.add(TopCampaigns.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_spend'] = totalSpend;
    data['total_impressions'] = totalImpressions;
    data['total_clicks'] = totalClicks;
    data['overall_ctr'] = overallCtr;
    if (byChannel != null) {
      data['by_channel'] = byChannel!.map((v) => v.toJson()).toList();
    }
    if (topCampaigns != null) {
      data['top_campaigns'] =
          topCampaigns!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ByChannel {
  String? channel;
  int? spend;
  int? impressions;
  int? clicks;

  ByChannel({this.channel, this.spend, this.impressions, this.clicks});

  ByChannel.fromJson(Map<String, dynamic> json) {
    channel = json['channel'];
    spend = (json['spend'] as num?)?.toInt();
    impressions = (json['impressions'] as num?)?.toInt();
    clicks = (json['clicks'] as num?)?.toInt();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['channel'] = channel;
    data['spend'] = spend;
    data['impressions'] = impressions;
    data['clicks'] = clicks;
    return data;
  }
}

class TopCampaigns {
  String? id;
  String? name;
  double? ctr;
  int? spend;

  TopCampaigns({this.id, this.name, this.ctr, this.spend});

  TopCampaigns.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    ctr = (json['ctr'] as num?)?.toDouble();
    spend = (json['spend'] as num?)?.toInt();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['ctr'] = ctr;
    data['spend'] = spend;
    return data;
  }
}
