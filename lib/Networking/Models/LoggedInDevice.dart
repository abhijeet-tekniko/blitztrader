class LoggedInDevice {
  String? message;
  String? token;
  List<Data>? data;

  LoggedInDevice({this.message, this.data,this.token});

  LoggedInDevice.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    token = json['token'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['token'] = token;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? deviceType;
  String? deviceName;
  String? browser;
  String? currentToken;
  String? lastLogin;
  String? sId;

  Data(
      {this.deviceType,
      this.deviceName,
      this.browser,
      this.currentToken,
      this.lastLogin,
      this.sId});

  Data.fromJson(Map<String, dynamic> json) {
    deviceType = json['deviceType'];
    deviceName = json['deviceName'];
    browser = json['browser'];
    currentToken = json['currentToken'];
    lastLogin = json['lastLogin'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['deviceType'] = deviceType;
    data['deviceName'] = deviceName;
    data['browser'] = browser;
    data['currentToken'] = currentToken;
    data['lastLogin'] = lastLogin;
    data['_id'] = sId;
    return data;
  }
}