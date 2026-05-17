class ForecastResponse {
  String? campaignId;
  List<ForecastPoint>? forecast;

  ForecastResponse({this.campaignId, this.forecast});

  ForecastResponse.fromJson(Map<String, dynamic> json) {
    campaignId = json['campaign_id'];
    if (json['forecast'] != null) {
      forecast = <ForecastPoint>[];
      json['forecast'].forEach((v) {
        forecast!.add(ForecastPoint.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['campaign_id'] = campaignId;
    if (forecast != null) {
      data['forecast'] = forecast!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ForecastPoint {
  String? date;
  double? predictedCtr;
  double? lowerBound;
  double? upperBound;

  ForecastPoint({this.date, this.predictedCtr, this.lowerBound, this.upperBound});

  ForecastPoint.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    predictedCtr = (json['predicted_ctr'] as num?)?.toDouble();
    lowerBound = (json['lower_bound'] as num?)?.toDouble();
    upperBound = (json['upper_bound'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['predicted_ctr'] = predictedCtr;
    data['lower_bound'] = lowerBound;
    data['upper_bound'] = upperBound;
    return data;
  }
}