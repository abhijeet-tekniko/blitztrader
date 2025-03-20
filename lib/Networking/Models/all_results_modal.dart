class AllResultsModal {
  String? message;
  List<AllResults>? allResults;
  int? availableDataCount;

  AllResultsModal({this.message, this.allResults, this.availableDataCount});

  AllResultsModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      allResults = <AllResults>[];
      json['data'].forEach((v) {
        allResults!.add(AllResults.fromJson(v));
      });
    }
    availableDataCount = json['availableDataCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (allResults != null) {
      data['data'] = allResults!.map((v) => v.toJson()).toList();
    }
    data['availableDataCount'] = availableDataCount;
    return data;
  }
}

class AllResults {
  String? mockTestSubmissionsId;
  String? mockTestId;
  String? packageId;
  String? score;
  int? totalQuestions;
  int? totalNumberOfMarks;
  String? mockTestName;
  String? packageName;
  String? submittedDate;

  AllResults(
      {this.mockTestSubmissionsId,
        this.mockTestId,
        this.packageId,
        this.score,
        this.totalQuestions,
        this.totalNumberOfMarks,
        this.mockTestName,
        this.packageName,
        this.submittedDate});

  AllResults.fromJson(Map<String, dynamic> json) {
    mockTestSubmissionsId = json['mockTestSubmissions_id'];
    mockTestId = json['mockTest_id'];
    packageId = json['package_id'];
    score = json['score'];
    totalQuestions = json['totalQuestions'];
    totalNumberOfMarks = json['totalNumberOfMarks'];
    mockTestName = json['mockTestName'];
    packageName = json['packageName'];
    submittedDate = json['submitted_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mockTestSubmissions_id'] = mockTestSubmissionsId;
    data['mockTest_id'] = mockTestId;
    data['package_id'] = packageId;
    data['score'] = score;
    data['totalQuestions'] = totalQuestions;
    data['totalNumberOfMarks'] = totalNumberOfMarks;
    data['mockTestName'] = mockTestName;
    data['packageName'] = packageName;
    data['submitted_date'] = submittedDate;
    return data;
  }
}
