class FAQNewModal {
  String? message;
  FaqNew? faqNew;
  int? availableDataCount;

  FAQNewModal({this.message, this.faqNew, this.availableDataCount});

  FAQNewModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    faqNew =
    json['data'] != null ? new FaqNew.fromJson(json['data']) : null;
    availableDataCount = json['availableDataCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.faqNew != null) {
      data['data'] = this.faqNew!.toJson();
    }
    data['availableDataCount'] = this.availableDataCount;
    return data;
  }
}

class FaqNew {
  List<FaqCategoryData>? faqCategoryData;
  List<FaqsData>? faqsData;

  FaqNew({this.faqCategoryData, this.faqsData});

  FaqNew.fromJson(Map<String, dynamic> json) {
    if (json['faqCategoryData'] != null) {
      faqCategoryData = <FaqCategoryData>[];
      json['faqCategoryData'].forEach((v) {
        faqCategoryData!.add(new FaqCategoryData.fromJson(v));
      });
    }
    if (json['faqsData'] != null) {
      faqsData = <FaqsData>[];
      json['faqsData'].forEach((v) {
        faqsData!.add(new FaqsData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.faqCategoryData != null) {
      data['faqCategoryData'] =
          this.faqCategoryData!.map((v) => v.toJson()).toList();
    }
    if (this.faqsData != null) {
      data['faqsData'] = this.faqsData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FaqCategoryData {
  String? faqCategoryId;
  String? faqCategoryName;

  FaqCategoryData({this.faqCategoryId, this.faqCategoryName});

  FaqCategoryData.fromJson(Map<String, dynamic> json) {
    faqCategoryId = json['faq_Category_id'];
    faqCategoryName = json['faqCategoryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['faq_Category_id'] = this.faqCategoryId;
    data['faqCategoryName'] = this.faqCategoryName;
    return data;
  }
}

class FaqsData {
  String? faqsId;
  String? faqCategoryId;
  String? question;
  String? answer;

  FaqsData({this.faqsId, this.faqCategoryId, this.question, this.answer});

  FaqsData.fromJson(Map<String, dynamic> json) {
    faqsId = json['faqs_id'];
    faqCategoryId = json['faq_category_id'];
    question = json['question'];
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['faqs_id'] = this.faqsId;
    data['faq_category_id'] = this.faqCategoryId;
    data['question'] = this.question;
    data['answer'] = this.answer;
    return data;
  }
}
