class StrategiesModel {
  String? status;
  String? message;
  List<Strategies>? data;

  StrategiesModel({this.status, this.message, this.data});

  StrategiesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Strategies>[];
      json['data'].forEach((v) {
        data!.add(Strategies.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Strategies {
  String? strategyId;
  String? icon;
  String? strategyName;
  String? description;
  String? strategyType;
  String? riskLevel;
  int? minimumAmount;
  String? assetClass;
  int? dd;
  int? roi;
  int? subscribers;
  Null? genralParameters;
  Null? specificParameters;
  Null? tags;
  int? averageRating;
  bool isFavourite = false;

  Strategies(
      {this.strategyId,
      this.strategyName,
      this.icon,
      this.description,
      this.strategyType,
      this.riskLevel,
      this.minimumAmount,
      this.assetClass,
      this.dd,
      this.roi,
      this.subscribers,
      this.genralParameters,
      this.specificParameters,
      this.tags,
      this.averageRating});

  Strategies.fromJson(Map<String, dynamic> json) {
    strategyId = json['strategyId'];
    icon = json['icon'];
    strategyName = json['strategyName'];
    description = json['description'];
    strategyType = json['strategyType']?.toString();
    riskLevel = json['riskLevel'];
    minimumAmount = json['minimumAmount'];
    assetClass = json['assetClass'];
    dd = json['dd'];
    roi = json['roi'];
    subscribers = json['subscribers'];
    genralParameters = json['genralParameters'];
    specificParameters = json['specificParameters'];
    tags = json['tags'];
    averageRating = json['averageRating'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['strategyId'] = strategyId;
    data['icon'] = icon;
    data['strategyName'] = strategyName;
    data['description'] = description;
    data['strategyType'] = strategyType;
    data['riskLevel'] = riskLevel;
    data['minimumAmount'] = minimumAmount;
    data['assetClass'] = assetClass;
    data['dd'] = dd;
    data['roi'] = roi;
    data['subscribers'] = subscribers;
    data['genralParameters'] = genralParameters;
    data['specificParameters'] = specificParameters;
    data['tags'] = tags;
    data['averageRating'] = averageRating;
    return data;
  }
}
