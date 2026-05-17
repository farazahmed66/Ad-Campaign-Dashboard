class AnomalyResponse {
  List<Anomaly>? anomalies;

  AnomalyResponse({this.anomalies});

  AnomalyResponse.fromJson(Map<String, dynamic> json) {
    if (json['anomalies'] != null) {
      anomalies = <Anomaly>[];
      json['anomalies'].forEach((v) {
        anomalies!.add(Anomaly.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (anomalies != null) {
      data['anomalies'] = anomalies!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Anomaly {
  String? campaignId;
  String? campaignName;
  String? type;
  String? severity;
  String? message;
  double? value;
  double? expectedValue;
  double? changePercent;
  String? detectedAt;

  Anomaly({
    this.campaignId,
    this.campaignName,
    this.type,
    this.severity,
    this.message,
    this.value,
    this.expectedValue,
    this.changePercent,
    this.detectedAt,
  });

  Anomaly.fromJson(Map<String, dynamic> json) {
    campaignId = json['campaign_id'];
    campaignName = json['campaign_name'];
    type = json['type'];
    severity = json['severity'];
    message = json['message'];
    value = (json['value'] as num?)?.toDouble();
    expectedValue = (json['expected_value'] as num?)?.toDouble();
    changePercent = (json['change_percent'] as num?)?.toDouble();
    detectedAt = json['detected_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['campaign_id'] = campaignId;
    data['campaign_name'] = campaignName;
    data['type'] = type;
    data['severity'] = severity;
    data['message'] = message;
    data['value'] = value;
    data['expected_value'] = expectedValue;
    data['change_percent'] = changePercent;
    data['detected_at'] = detectedAt;
    return data;
  }
}