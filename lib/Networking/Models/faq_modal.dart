class FAQModal {
  int? availableDataCount;
  List<FaqCategory>? faqCategory;

  FAQModal({this.availableDataCount, this.faqCategory});

  FAQModal.fromJson(Map<String, dynamic> json) {
    availableDataCount = json['availableDataCount'];
    if (json['faqCategory'] != null) {
      faqCategory = <FaqCategory>[];
      json['faqCategory'].forEach((v) {
        faqCategory!.add(FaqCategory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['availableDataCount'] = availableDataCount;
    if (faqCategory != null) {
      data['faqCategory'] = faqCategory!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FaqCategory {
  String? faqCategoryId;
  String? faqCategoryName;
  bool? isActive;
  bool? isDeleted;

  FaqCategory(
      {this.faqCategoryId,
        this.faqCategoryName,
        this.isActive,
        this.isDeleted});

  FaqCategory.fromJson(Map<String, dynamic> json) {
    faqCategoryId = json['faq_category_id'];
    faqCategoryName = json['faqCategoryName'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['faq_category_id'] = faqCategoryId;
    data['faqCategoryName'] = faqCategoryName;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    return data;
  }
}
