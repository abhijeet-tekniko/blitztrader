// class MockQuestionModal {
//   String? message;
//   MockDetail? mockDetail;
//
//   MockQuestionModal({this.message, this.mockDetail});
//
//   MockQuestionModal.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     mockDetail = json['data'] != null
//         ? MockDetail.fromJson(json['data'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['message'] = message;
//     if (mockDetail != null) {
//       data['data'] = mockDetail!.toJson();
//     }
//     return data;
//   }
// }
//
// class MockDetail {
//   String? mockTestId;
//   String? mockTestName;
//   int? durationInMinutes;
//   List<Subjects>? subjects;
//   List<Questions>? questions;
//
//   MockDetail(
//       {this.mockTestId,
//         this.mockTestName,
//         this.durationInMinutes,
//         this.subjects,
//         this.questions});
//
//   MockDetail.fromJson(Map<String, dynamic> json) {
//     mockTestId = json['mockTestId'];
//     mockTestName = json['mockTestName'];
//     durationInMinutes = json['durationInMinutes'];
//     if (json['subjects'] != null) {
//       subjects = <Subjects>[];
//       json['subjects'].forEach((v) {
//         subjects!.add(Subjects.fromJson(v));
//       });
//     }
//     if (json['questions'] != null) {
//       questions = <Questions>[];
//       json['questions'].forEach((v) {
//         questions!.add(Questions.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['mockTestId'] = mockTestId;
//     data['mockTestName'] = mockTestName;
//     data['durationInMinutes'] = durationInMinutes;
//     if (subjects != null) {
//       data['subjects'] = subjects!.map((v) => v.toJson()).toList();
//     }
//     if (questions != null) {
//       data['questions'] = questions!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class Subjects {
//   String? subjectId;
//   String? subjectName;
//
//   Subjects({this.subjectId, this.subjectName});
//
//   Subjects.fromJson(Map<String, dynamic> json) {
//     subjectId = json['subjectId'];
//     subjectName = json['subjectName'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['subjectId'] = subjectId;
//     data['subjectName'] = subjectName;
//     return data;
//   }
// }
//
// class Questions {
//   String? questionId;
//   String? subjectId;
//   String? question;
//   List<String>? options;
//   String? questionType;
//   String? typeOfQuestion;
//   List<SubQuestions>? subQuestions;
//
//   Questions(
//       {this.questionId,
//         this.subjectId,
//         this.question,
//         this.options,
//         this.questionType,
//         this.typeOfQuestion,
//         this.subQuestions});
//
//   Questions.fromJson(Map<String, dynamic> json) {
//     questionId = json['questionId'];
//     subjectId = json['subjectId'];
//     question = json['question'];
//     options = json['options'].cast<String>();
//     questionType = json['questionType'];
//     typeOfQuestion = json['typeOfQuestion'];
//     if (json['subQuestions'] != null) {
//       subQuestions = <SubQuestions>[];
//       json['subQuestions'].forEach((v) {
//         subQuestions!.add(SubQuestions.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['questionId'] = questionId;
//     data['subjectId'] = subjectId;
//     data['question'] = question;
//     data['options'] = options;
//     data['questionType'] = questionType;
//     data['typeOfQuestion'] = typeOfQuestion;
//     if (subQuestions != null) {
//       data['subQuestions'] = subQuestions!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class SubQuestions {
//   String? subQuestionId;
//   String? questionId;
//   String? question;
//   List<String>? options;
//
//   SubQuestions(
//       {this.subQuestionId, this.questionId, this.question, this.options});
//
//   SubQuestions.fromJson(Map<String, dynamic> json) {
//     subQuestionId = json['subQuestionId'];
//     questionId = json['questionId'];
//     question = json['question'];
//     options = json['options'].cast<String>();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['subQuestionId'] = subQuestionId;
//     data['questionId'] = questionId;
//     data['question'] = question;
//     data['options'] = options;
//     return data;
//   }
// }


class MockQuestionModal {
  String? message;
  MockDetail? mockDetail;

  MockQuestionModal({this.message, this.mockDetail});

  MockQuestionModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    mockDetail = json['data'] != null
        ? MockDetail.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (mockDetail != null) {
      data['data'] = mockDetail!.toJson();
    }
    return data;
  }
}

class MockDetail {
  String? mockTestId;
  String? mockTestName;
  int? durationInMinutes;
  List<Subjects>? subjects;
  List<SubjectQuestions>? subjectQuestions;

  MockDetail(
      {this.mockTestId,
        this.mockTestName,
        this.durationInMinutes,
        this.subjects,
        this.subjectQuestions});

  MockDetail.fromJson(Map<String, dynamic> json) {
    mockTestId = json['mockTestId'];
    mockTestName = json['mockTestName'];
    durationInMinutes = json['durationInMinutes'];
    if (json['subjects'] != null) {
      subjects = <Subjects>[];
      json['subjects'].forEach((v) {
        subjects!.add(Subjects.fromJson(v));
      });
    }
    if (json['subjectQuestions'] != null) {
      subjectQuestions = <SubjectQuestions>[];
      json['subjectQuestions'].forEach((v) {
        subjectQuestions!.add(SubjectQuestions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mockTestId'] = mockTestId;
    data['mockTestName'] = mockTestName;
    data['durationInMinutes'] = durationInMinutes;
    if (subjects != null) {
      data['subjects'] = subjects!.map((v) => v.toJson()).toList();
    }
    if (subjectQuestions != null) {
      data['subjectQuestions'] =
          subjectQuestions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subjects {
  String? subjectId;
  String? subjectName;
  int? numberOfQuestions;
  int? numberOfQuestionsBharatSat;
  int? numberOfQuestionsBank;

  Subjects({this.subjectId, this.subjectName, this.numberOfQuestions});

  Subjects.fromJson(Map<String, dynamic> json) {
    subjectId = json['subjectId'];
    subjectName = json['subjectName'];
    numberOfQuestions = json['numberOfQuestions'];
    numberOfQuestionsBharatSat = json['numberOfQuestionsBharatSat'];
    numberOfQuestionsBank = json['numberOfQuestionsBank'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subjectId'] = subjectId;
    data['subjectName'] = subjectName;
    data['numberOfQuestions'] = numberOfQuestions;
    data['numberOfQuestionsBharatSat'] = numberOfQuestionsBharatSat;
    data['numberOfQuestionsBank'] = numberOfQuestionsBank;
    return data;
  }
}

class SubjectQuestions {
  String? subjectId;
  List<Questions>? questions;

  SubjectQuestions({this.subjectId, this.questions});

  SubjectQuestions.fromJson(Map<String, dynamic> json) {
    subjectId = json['subjectId'];
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subjectId'] = subjectId;
    if (questions != null) {
      data['questions'] = questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Questions {
  String? questionId;
  String? subjectId;
  String? question;
  int? questionNO = 0;
  List<String>? options;
  String selectedOptions = '-1';
  String? questionType;
  String? typeOfQuestion;
  List<SubQuestions>? subQuestions;

  Questions(
      {this.questionId,
        this.subjectId,
        this.question,
        this.options,
        this.questionType,
        this.typeOfQuestion,
        this.subQuestions});

  Questions.fromJson(Map<String, dynamic> json) {
    questionId = json['questionId'];
    subjectId = json['subjectId'];
    question = json['question'];
    options = json['options'].cast<String>();
    questionType = json['questionType'];
    typeOfQuestion = json['typeOfQuestion'];
    if (json['subQuestions'] != null) {
      subQuestions = <SubQuestions>[];
      json['subQuestions'].forEach((v) {
        subQuestions!.add(SubQuestions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['questionId'] = questionId;
    data['subjectId'] = subjectId;
    data['question'] = question;
    data['options'] = options;
    data['questionType'] = questionType;
    data['typeOfQuestion'] = typeOfQuestion;
    if (subQuestions != null) {
      data['subQuestions'] = subQuestions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubQuestions {
  String? subQuestionId;
  String? questionId;
  String? question;
  String selectedOptions = '-1';
  List<String>? options;

  SubQuestions(
      {this.subQuestionId, this.questionId, this.question, this.options});

  SubQuestions.fromJson(Map<String, dynamic> json) {
    subQuestionId = json['subQuestionId'];
    questionId = json['questionId'];
    question = json['question'];
    options = json['options'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subQuestionId'] = subQuestionId;
    data['questionId'] = questionId;
    data['question'] = question;
    data['options'] = options;
    return data;
  }
}
