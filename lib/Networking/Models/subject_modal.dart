class SubjectModal {
  String? message;
  List<SubjectList>? subjectList;

  SubjectModal({this.message, this.subjectList});

  SubjectModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      subjectList = <SubjectList>[];
      json['data'].forEach((v) {
        subjectList!.add(SubjectList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (subjectList != null) {
      data['data'] = subjectList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubjectList {
  String? subjectId;
  String? subjectName;
  String? colorCode;
  String? subjectImage;
  String? studyMaterialId;
  String? classId;
  String? className;
  String? medium;

  SubjectList(
      {this.subjectId,
        this.subjectName,
        this.colorCode,
        this.subjectImage,
        this.studyMaterialId,
        this.classId,
        this.className,
        this.medium});

  SubjectList.fromJson(Map<String, dynamic> json) {
    subjectId = json['subject_id'];
    subjectName = json['subject_name'];
    colorCode = json['color_code'];
    subjectImage = json['subject_image'];
    studyMaterialId = json['studyMaterial_id'];
    classId = json['class_id'];
    className = json['class_name'];
    medium = json['medium'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subject_id'] = subjectId;
    data['subject_name'] = subjectName;
    data['color_code'] = colorCode;
    data['subject_image'] = subjectImage;
    data['studyMaterial_id'] = studyMaterialId;
    data['class_id'] = classId;
    data['class_name'] = className;
    data['medium'] = medium;
    return data;
  }
}
