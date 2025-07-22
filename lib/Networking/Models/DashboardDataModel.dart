class DashboardDataModel {
  String? status;
  String? message;
  Data? data;

  DashboardDataModel({this.status, this.message, this.data});

  DashboardDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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

class Data {
  String? openingBalance;
  String? usedMargin;
  String? availableMargin;
  String? totalProfitAndLoss;
  String? peakMargin;
  String? lastLogin;

  Data(
      {this.openingBalance,
      this.usedMargin,
      this.availableMargin,
      this.totalProfitAndLoss,
      this.peakMargin,
      this.lastLogin});

  Data.fromJson(Map<String, dynamic> json) {
    openingBalance = json['openingBalance'].toString();
    usedMargin = json['usedMargin'].toString();
    availableMargin = json['availableMargin'].toString();
    totalProfitAndLoss = json['totalProfitAndLoss'].toString();
    peakMargin = json['peakMargin'].toString();
    lastLogin = json['lastLogin'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['openingBalance'] = openingBalance;
    data['usedMargin'] = usedMargin;
    data['availableMargin'] = availableMargin;
    data['totalProfitAndLoss'] = totalProfitAndLoss;
    data['peakMargin'] = peakMargin;
    data['lastLogin'] = lastLogin;
    return data;
  }
}