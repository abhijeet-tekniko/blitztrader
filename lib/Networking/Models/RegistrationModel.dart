class RegistrationModel {
  String? status;
  String? message;
  Data? data;

  RegistrationModel({this.status, this.message, this.data});

  RegistrationModel.fromJson(Map<String, dynamic> json) {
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
  String? refrenceNumber;

  Data({this.refrenceNumber});

  Data.fromJson(Map<String, dynamic> json) {
    refrenceNumber = json['refrenceNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['refrenceNumber'] = refrenceNumber;
    return data;
  }
}