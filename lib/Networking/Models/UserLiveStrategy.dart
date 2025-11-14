import 'GetStrategiesStatisticsModel.dart';

class UserLiveStrategyModel {
  String? status;
  String? message;
  List<UserLiveStrategy>? data;

  UserLiveStrategyModel({this.status, this.message, this.data});

  UserLiveStrategyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <UserLiveStrategy>[];
      json['data'].forEach((v) {
        data!.add(new UserLiveStrategy.fromJson(v));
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

class UserLiveStrategy {
  String? strategyId;
  String? strategyInstanceId;
  String? name;
  String? icon;
  // String? price;
  int? multipler;
  int? isRunning;
  List<int>? pnl;
  String? realizedMTM;
  String? unRealizedMTM;
  List<StrategiesStatistics>? strategiesStatistics;

  UserLiveStrategy(
      {this.strategyId,
      this.strategyInstanceId,
      this.name,
      this.icon,
      this.multipler,
      this.isRunning,
      this.pnl});

  UserLiveStrategy.fromJson(Map<String, dynamic> json) {
    strategyId = json['strategyId'];
    strategyInstanceId = json['strategyInstanceId'];
    name = json['name'];
    icon = json['icon'];
    multipler = json['multipler'];
    isRunning = json['isRunning'];
    pnl = json['pnl'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['strategyId'] = strategyId;
    data['strategyInstanceId'] = strategyInstanceId;
    data['name'] = name;
    data['icon'] = icon;
    data['multipler'] = multipler;
    data['isRunning'] = isRunning;
    data['pnl'] = pnl;
    return data;
  }
}