class ModulesModal {
  String? message;
  String? subjectName;
  String? subjectId;
  String? medium;
  List<ModuleList>? moduleList;

  ModulesModal(
      {this.message,
        this.subjectName,
        this.subjectId,
        this.medium,
        this.moduleList});

  ModulesModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    subjectName = json['subject_name'];
    subjectId = json['subject_id'];
    medium = json['medium'];
    if (json['moduleList'] != null) {
      moduleList = <ModuleList>[];
      json['moduleList'].forEach((v) {
        moduleList!.add(ModuleList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['subject_name'] = subjectName;
    data['subject_id'] = subjectId;
    data['medium'] = medium;
    if (moduleList != null) {
      data['moduleList'] = moduleList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ModuleList {
  String? moduleId;
  String? moduleName;

  ModuleList({this.moduleId, this.moduleName});

  ModuleList.fromJson(Map<String, dynamic> json) {
    moduleId = json['module_id'];
    moduleName = json['module_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['module_id'] = moduleId;
    data['module_name'] = moduleName;
    return data;
  }
}
