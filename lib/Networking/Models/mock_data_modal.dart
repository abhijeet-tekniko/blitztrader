class MockDataModal {
  String? message;
  List<MockData>? mockData;

  MockDataModal({this.message, this.mockData});

  MockDataModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      mockData = <MockData>[];
      json['data'].forEach((v) {
        mockData!.add(MockData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (mockData != null) {
      data['data'] = mockData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MockData {
  String? orderId;
  String? packageId;
  String? packageName;
  int? validityInDays;
  String? mockTestId;
  String? mockTestName;
  int? durationInMinutes;
  int? numberOfAttempts;
  int? remainingAttempts;
  bool? isPackageExpired;
  int? totalQuestions;
  int? numberOfQuestions;
  List<SubjectData>? subjectData;
  String? date;
  String? expireDate;

  MockData(
      {this.orderId,
        this.packageId,
        this.packageName,
        this.validityInDays,
        this.mockTestId,
        this.mockTestName,
        this.durationInMinutes,
        this.numberOfAttempts,
        this.numberOfQuestions,
        this.remainingAttempts,
        this.isPackageExpired,
        this.totalQuestions,
        this.subjectData,
        this.date,
        this.expireDate,
      });

  MockData.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    packageId = json['package_id'];
    packageName = json['packageName'];
    validityInDays = json['validityInDays'];
    mockTestId = json['mockTest_id'];
    mockTestName = json['mockTestName'];
    durationInMinutes = json['durationInMinutes'];
    numberOfAttempts = json['numberOfAttempts'];
    remainingAttempts = json['remainingAttempts'];
    isPackageExpired = json['isPackageExpired'];
    totalQuestions = json['totalQuestions'];
    numberOfQuestions = json['numberOfQuestions'];
    if (json['subjectData'] != null) {
      subjectData = <SubjectData>[];
      json['subjectData'].forEach((v) {
        subjectData!.add(SubjectData.fromJson(v));
      });
    }
    date = json['date'];
    expireDate = json['expireDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['order_id'] = orderId;
    data['package_id'] = packageId;
    data['packageName'] = packageName;
    data['validityInDays'] = validityInDays;
    data['mockTest_id'] = mockTestId;
    data['mockTestName'] = mockTestName;
    data['durationInMinutes'] = durationInMinutes;
    data['numberOfAttempts'] = numberOfAttempts;
    data['remainingAttempts'] = remainingAttempts;
    data['isPackageExpired'] = isPackageExpired;
    data['totalQuestions'] = totalQuestions;
    data['numberOfQuestions'] = numberOfQuestions;
    if (subjectData != null) {
      data['subjectData'] = subjectData!.map((v) => v.toJson()).toList();
    }
    data['date'] = date;
    data['expireDate'] = expireDate;
    return data;
  }
}

class SubjectData {
  String? subjectId;
  String? subjectName;

  SubjectData({this.subjectId, this.subjectName});

  SubjectData.fromJson(Map<String, dynamic> json) {
    subjectId = json['subjectId'];
    subjectName = json['subjectName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subjectId'] = subjectId;
    data['subjectName'] = subjectName;
    return data;
  }
}
