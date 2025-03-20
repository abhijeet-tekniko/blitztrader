class ClassModal {
  String? message;
  List<ClassData>? classData;

  ClassModal({this.message, this.classData});

  ClassModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      classData = <ClassData>[];
      json['data'].forEach((v) {
        classData!.add(ClassData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (classData != null) {
      data['data'] = classData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ClassData {
  String? sId;
  String? className;
  String? classEndDate;
  bool? isActive;
  bool? isDeleted;
  String? createdDate;
  String? updatedDate;
  int? iV;

  ClassData(
      {this.sId,
        this.className,
        this.classEndDate,
        this.isActive,
        this.isDeleted,
        this.createdDate,
        this.updatedDate,
        this.iV});

  ClassData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    className = json['class_name'];
    classEndDate = json['class_end_date'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['class_name'] = className;
    data['class_end_date'] = classEndDate;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['__v'] = iV;
    return data;
  }
}
