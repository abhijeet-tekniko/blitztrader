class FAQCategoryModal {
  int? availableDataCount;
  List<FaqData>? faqData;

  FAQCategoryModal({this.availableDataCount, this.faqData});

  FAQCategoryModal.fromJson(Map<String, dynamic> json) {
    availableDataCount = json['availableDataCount'];
    if (json['faqData'] != null) {
      faqData = <FaqData>[];
      json['faqData'].forEach((v) {
        faqData!.add(FaqData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['availableDataCount'] = availableDataCount;
    if (faqData != null) {
      data['faqData'] = faqData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FaqData {
  String? faqId;
  String? faqCategoryId;
  String? faqCategoryName;
  String? question;
  String? answer;
  bool? isActive;
  bool? isDeleted;

  FaqData(
      {this.faqId,
        this.faqCategoryId,
        this.faqCategoryName,
        this.question,
        this.answer,
        this.isActive,
        this.isDeleted});

  FaqData.fromJson(Map<String, dynamic> json) {
    faqId = json['faq_id'];
    faqCategoryId = json['faq_category_id'];
    faqCategoryName = json['faqCategoryName'];
    question = json['question'];
    answer = json['answer'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['faq_id'] = faqId;
    data['faq_category_id'] = faqCategoryId;
    data['faqCategoryName'] = faqCategoryName;
    data['question'] = question;
    data['answer'] = answer;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    return data;
  }
}
