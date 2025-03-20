class RefundAndCancellationModal {
  String? message;
  RefundAndCancellationData? refundAndCancellationData;

  RefundAndCancellationModal({this.message, this.refundAndCancellationData});

  RefundAndCancellationModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    refundAndCancellationData = json['data'] != null
        ? RefundAndCancellationData.fromJson(
        json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (refundAndCancellationData != null) {
      data['data'] =
          refundAndCancellationData!.toJson();
    }
    return data;
  }
}

class RefundAndCancellationData {
  String? sId;
  String? title;
  String? details;
  bool? isActive;
  bool? isDeleted;
  String? createdDate;
  String? updatedDate;
  int? iV;

  RefundAndCancellationData(
      {this.sId,
        this.title,
        this.details,
        this.isActive,
        this.isDeleted,
        this.createdDate,
        this.updatedDate,
        this.iV});

  RefundAndCancellationData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    details = json['details'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['title'] = title;
    data['details'] = details;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['__v'] = iV;
    return data;
  }
}
