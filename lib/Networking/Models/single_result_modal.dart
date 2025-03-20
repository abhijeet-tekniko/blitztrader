class SingleResultModal {
  String? message;
  SingleResultData? singleResultData;

  SingleResultModal({this.message, this.singleResultData});

  SingleResultModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    singleResultData = json['data'] != null
        ? SingleResultData.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (singleResultData != null) {
      data['data'] = singleResultData!.toJson();
    }
    return data;
  }
}

class SingleResultData {
  String? mockTestId;
  String? mockTestName;
  int? durationInMinutes;
  String? score;
  int? totalMarks;
  int? totalQuestions;
  int? totalAttemptQuestions;
  int? totalUnattemptedQuestions;
  int? totalIncorrectQuestions;
  int? totalCorrectQuestions;
  String? submittedTime;
  List<Subjects>? subjects;
  List<Questions>? questions;

  SingleResultData(
      {this.mockTestId,
        this.mockTestName,
        this.durationInMinutes,
        this.score,
        this.totalMarks,
        this.totalQuestions,
        this.totalAttemptQuestions,
        this.totalUnattemptedQuestions,
        this.totalIncorrectQuestions,
        this.totalCorrectQuestions,
        this.submittedTime,
        this.subjects,
        this.questions});

  SingleResultData.fromJson(Map<String, dynamic> json) {
    mockTestId = json['mockTestId'];
    mockTestName = json['mockTestName'];
    durationInMinutes = json['durationInMinutes'];
    score = json['score'];
    totalMarks = json['totalMarks'];
    totalQuestions = json['totalQuestions'];
    totalAttemptQuestions = json['totalAttemptQuestions'];
    totalUnattemptedQuestions = json['totalUnattemptedQuestions'];
    totalIncorrectQuestions = json['totalIncorrectQuestions'];
    totalCorrectQuestions = json['totalCorrectQuestions'];
    submittedTime = json['submittedTime'];
    if (json['subjects'] != null) {
      subjects = <Subjects>[];
      json['subjects'].forEach((v) {
        subjects!.add(Subjects.fromJson(v));
      });
    }
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mockTestId'] = mockTestId;
    data['mockTestName'] = mockTestName;
    data['durationInMinutes'] = durationInMinutes;
    data['score'] = score;
    data['totalMarks'] = totalMarks;
    data['totalQuestions'] = totalQuestions;
    data['totalAttemptQuestions'] = totalAttemptQuestions;
    data['totalUnattemptedQuestions'] = totalUnattemptedQuestions;
    data['totalIncorrectQuestions'] = totalIncorrectQuestions;
    data['totalCorrectQuestions'] = totalCorrectQuestions;
    data['submittedTime'] = submittedTime;
    if (subjects != null) {
      data['subjects'] = subjects!.map((v) => v.toJson()).toList();
    }
    if (questions != null) {
      data['questions'] = questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subjects {
  String? subjectId;
  String? subjectName;
  int? totalQuestions;
  int? attemptedQuestions;
  int? unattemptedQuestions;
  int? correctQuestions;
  int? incorrectQuestions;
  String? score;

  Subjects(
      {this.subjectId,
        this.subjectName,
        this.totalQuestions,
        this.attemptedQuestions,
        this.unattemptedQuestions,
        this.correctQuestions,
        this.incorrectQuestions,
        this.score});

  Subjects.fromJson(Map<String, dynamic> json) {
    subjectId = json['subjectId'];
    subjectName = json['subjectName'];
    totalQuestions = json['totalQuestions'];
    attemptedQuestions = json['attemptedQuestions'];
    unattemptedQuestions = json['unattemptedQuestions'];
    correctQuestions = json['correctQuestions'];
    incorrectQuestions = json['incorrectQuestions'];
    score = json['score'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subjectId'] = subjectId;
    data['subjectName'] = subjectName;
    data['totalQuestions'] = totalQuestions;
    data['attemptedQuestions'] = attemptedQuestions;
    data['unattemptedQuestions'] = unattemptedQuestions;
    data['correctQuestions'] = correctQuestions;
    data['incorrectQuestions'] = incorrectQuestions;
    data['score'] = score;
    return data;
  }
}

class Questions {
  String? questionId;
  String? subjectId;
  String? question;
  List<String>? options;
  int? selectedOption;
  String? questionType;
  String? typeOfQuestion;
  int? correctOption;
  String? solution;
  List<SubQuestions>? subQuestions;

  Questions(
      {this.questionId,
        this.subjectId,
        this.question,
        this.options,
        this.selectedOption,
        this.questionType,
        this.typeOfQuestion,
        this.correctOption,
        this.solution,
        this.subQuestions});

  Questions.fromJson(Map<String, dynamic> json) {
    questionId = json['questionId'];
    subjectId = json['subjectId'];
    question = json['question'];
    options = json['options'].cast<String>();
    selectedOption = json['selectedOption'];
    questionType = json['questionType'];
    typeOfQuestion = json['typeOfQuestion'];
    correctOption = json['correctOption'];
    solution = json['solution'];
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
    data['selectedOption'] = selectedOption;
    data['questionType'] = questionType;
    data['typeOfQuestion'] = typeOfQuestion;
    data['correctOption'] = correctOption;
    data['solution'] = solution;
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
  List<String>? options;
  int? selectedOption;
  int? correctOption;
  String? solution;

  SubQuestions(
      {this.subQuestionId,
        this.questionId,
        this.question,
        this.options,
        this.selectedOption,
        this.correctOption,
        this.solution});

  SubQuestions.fromJson(Map<String, dynamic> json) {
    subQuestionId = json['subQuestionId'];
    questionId = json['questionId'];
    question = json['question'];
    options = json['options'].cast<String>();
    selectedOption = json['selectedOption'];
    correctOption = json['correctOption'];
    solution = json['solution'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subQuestionId'] = subQuestionId;
    data['questionId'] = questionId;
    data['question'] = question;
    data['options'] = options;
    data['selectedOption'] = selectedOption;
    data['correctOption'] = correctOption;
    data['solution'] = solution;
    return data;
  }
}
