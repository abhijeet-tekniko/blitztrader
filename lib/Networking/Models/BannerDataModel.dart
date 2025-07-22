class BannerDataModel {
  String? status;
  String? message;
  List<Banners>? data;

  BannerDataModel({this.status, this.message, this.data});

  BannerDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Banners>[];
      json['data'].forEach((v) {
        data!.add(Banners.fromJson(v));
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

class Banners {
  String? imageUrl;
  String? targetUrl;

  Banners({this.imageUrl, this.targetUrl});

  Banners.fromJson(Map<String, dynamic> json) {
    imageUrl = json['imageUrl'];
    targetUrl = json['targetUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['imageUrl'] = imageUrl;
    data['targetUrl'] = targetUrl;
    return data;
  }
}