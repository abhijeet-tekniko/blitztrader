class MarketWatchModel {
  String? status;
  String? message;
  List<String>? data;

  MarketWatchModel({this.status, this.message, this.data});

  MarketWatchModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];

    // Convert List<int> to List<String>
    data = (json['data'] as List).map((e) => e.toString()).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    data['data'] = this.data;
    return data;
  }
}
