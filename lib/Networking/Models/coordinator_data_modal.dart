class CoordinatorDataModal {
  String? message;
  CoordinatorData? coordinatorData;

  CoordinatorDataModal({this.message, this.coordinatorData});

  CoordinatorDataModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    coordinatorData = json['CoordinatorData'] != null
        ? CoordinatorData.fromJson(json['CoordinatorData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (coordinatorData != null) {
      data['CoordinatorData'] = coordinatorData!.toJson();
    }
    return data;
  }
}

class CoordinatorData {
  String? coordinatorId;
  String? name;
  String? email;
  String? mobile;
  String? dateOfBirth;
  String? qualification;
  String? referralCode;
  bool? isDeleted;
  bool? isActive;
  bool? notifyEmail;
  String? createdDate;
  String? updatedDate;
  int? iV;

  CoordinatorData(
      {this.coordinatorId,
        this.name,
        this.email,
        this.mobile,
        this.dateOfBirth,
        this.qualification,
        this.referralCode,
        this.isDeleted,
        this.isActive,
        this.notifyEmail,
        this.createdDate,
        this.updatedDate,
        this.iV});

  CoordinatorData.fromJson(Map<String, dynamic> json) {
    coordinatorId = json['coordinator_id'];
    name = json['name'];
    email = json['email'];
    mobile = json['mobile'];
    dateOfBirth = json['dateOfBirth'];
    qualification = json['qualification'];
    referralCode = json['referralCode'];
    isDeleted = json['is_deleted'];
    isActive = json['is_active'];
    notifyEmail = json['notifyEmail'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['coordinator_id'] = coordinatorId;
    data['name'] = name;
    data['email'] = email;
    data['mobile'] = mobile;
    data['dateOfBirth'] = dateOfBirth;
    data['qualification'] = qualification;
    data['referralCode'] = referralCode;
    data['is_deleted'] = isDeleted;
    data['is_active'] = isActive;
    data['notifyEmail'] = notifyEmail;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['__v'] = iV;
    return data;
  }
}
