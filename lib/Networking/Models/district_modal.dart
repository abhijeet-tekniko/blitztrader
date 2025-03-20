class DistrictModal {
  String? message;
  List<DistrictList>? districtList;

  DistrictModal({this.message, this.districtList});

  DistrictModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      districtList = <DistrictList>[];
      json['data'].forEach((v) {
        districtList!.add(DistrictList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (districtList != null) {
      data['data'] = districtList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DistrictList {
  String? sId;
  String? name;
  State? state;
  bool? isActive;
  bool? isDeleted;
  String? createdDate;
  String? updatedDate;
  int? iV;

  DistrictList(
      {this.sId,
        this.name,
        this.state,
        this.isActive,
        this.isDeleted,
        this.createdDate,
        this.updatedDate,
        this.iV});

  DistrictList.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    state = json['state'] != null ? State.fromJson(json['state']) : null;
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    if (state != null) {
      data['state'] = state!.toJson();
    }
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['__v'] = iV;
    return data;
  }
}

class State {
  String? sId;
  String? name;
  bool? isActive;
  bool? isDeleted;
  String? createdDate;
  String? updatedDate;
  int? iV;

  State(
      {this.sId,
        this.name,
        this.isActive,
        this.isDeleted,
        this.createdDate,
        this.updatedDate,
        this.iV});

  State.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['__v'] = iV;
    return data;
  }
}
