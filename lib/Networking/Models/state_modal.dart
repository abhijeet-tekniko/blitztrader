class StateModal {
  String? message;
  List<StateList>? stateList;

  StateModal({this.message, this.stateList});

  StateModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      stateList = <StateList>[];
      json['data'].forEach((v) {
        stateList!.add(StateList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (stateList != null) {
      data['data'] = stateList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class StateList {
  String? sId;
  String? name;
  bool? isActive;
  bool? isDeleted;
  String? createdDate;
  String? updatedDate;
  int? iV;

  StateList(
      {this.sId,
        this.name,
        this.isActive,
        this.isDeleted,
        this.createdDate,
        this.updatedDate,
        this.iV});

  StateList.fromJson(Map<String, dynamic> json) {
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
