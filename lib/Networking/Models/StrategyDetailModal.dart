class StrategyDetailModal {
  String? status;
  String? message;
  StrategyDetail? data;

  StrategyDetailModal({this.status, this.message, this.data});

  StrategyDetailModal.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? StrategyDetail.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class StrategyDetail {
  String? strategyId;
  String? strategyName;
  String? description;
  String? strategyType;
  String? riskLevel;
  int? minimumAmount;
  String? assetClass;
  double? dd;
  double? roi;
  int? subscribers;
  List<GenralParameters>? genralParameters;
  List<SpecificParameters>? specificParameters;
  List<String>? tags;
  int? averageRating;
  int? fees;
  bool isFavourite = false;


  StrategyDetail(
      {this.strategyId,
        this.strategyName,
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
        this.averageRating,
        this.fees});

  StrategyDetail.fromJson(Map<String, dynamic> json) {
    strategyId = json['strategyId'];
    strategyName = json['strategyName'];
    description = json['description'];
    strategyType = json['strategyType'];
    riskLevel = json['riskLevel'];
    minimumAmount = json['minimumAmount'];
    assetClass = json['assetClass'];
    dd = (json['dd'] != null) ? double.tryParse(json['dd'].toString()) ?? 0.0 : 0.0;
    roi = (json['roi'] != null) ? double.tryParse(json['roi'].toString()) ?? 0.0 : 0.0;
    subscribers = json['subscribers'];
    if (json['genralParameters'] != null) {
      genralParameters = <GenralParameters>[];
      json['genralParameters'].forEach((v) {
        genralParameters!.add(GenralParameters.fromJson(v));
      });
    }
    if (json['specificParameters'] != null) {
      specificParameters = <SpecificParameters>[];
      json['specificParameters'].forEach((v) {
        specificParameters!.add(SpecificParameters.fromJson(v));
      });
    }
    tags = json['tags'].cast<String>();
    averageRating = json['averageRating'];
    fees = json['fees'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['strategyId'] = strategyId;
    data['strategyName'] = strategyName;
    data['description'] = description;
    data['strategyType'] = strategyType;
    data['riskLevel'] = riskLevel;
    data['minimumAmount'] = minimumAmount;
    data['assetClass'] = assetClass;
    data['dd'] = dd;
    data['roi'] = roi;
    data['subscribers'] = subscribers;
    if (genralParameters != null) {
      data['genralParameters'] =
          genralParameters!.map((v) => v.toJson()).toList();
    }
    if (specificParameters != null) {
      data['specificParameters'] =
          specificParameters!.map((v) => v.toJson()).toList();
    }
    data['tags'] = tags;
    data['averageRating'] = averageRating;
    data['fees'] = fees;
    return data;
  }
}

class GenralParameters {
  String? name;
  String? value;

  GenralParameters({this.name, this.value});

  GenralParameters.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['value'] = value;
    return data;
  }
}

class SpecificParameters {
  String? name;
  String? value;

  SpecificParameters({this.name, this.value});

  SpecificParameters.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['value'] = value;
    return data;
  }
}
