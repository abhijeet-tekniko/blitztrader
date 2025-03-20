class BlogDetailModal {
  String? message;
  BlogDataDetail? data;
  int? availableDataCount;

  BlogDetailModal({this.message, this.data, this.availableDataCount});

  BlogDetailModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? BlogDataDetail.fromJson(json['data']) : null;
    availableDataCount = json['availableDataCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['availableDataCount'] = availableDataCount;
    return data;
  }
}

class BlogDataDetail {
  BlogCData? blogCategoryData;
  List<RelatedBlogs>? relatedBlogs;

  BlogDataDetail({this.blogCategoryData, this.relatedBlogs});

  BlogDataDetail.fromJson(Map<String, dynamic> json) {
    blogCategoryData = json['blogCategoryData'] != null
        ? BlogCData.fromJson(json['blogCategoryData'])
        : null;
    if (json['relatedBlogs'] != null) {
      relatedBlogs = <RelatedBlogs>[];
      json['relatedBlogs'].forEach((v) {
        relatedBlogs!.add(RelatedBlogs.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (blogCategoryData != null) {
      data['blogCategoryData'] = blogCategoryData!.toJson();
    }
    if (relatedBlogs != null) {
      data['relatedBlogs'] = relatedBlogs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BlogCData {
  String? sId;
  String? categoryId;
  String? authorId;
  String? name;
  String? date;
  String? title;
  String? featuredImage;
  String? mainImage;
  String? briefIntro;
  String? details;
  bool? isActive;
  bool? isDeleted;
  String? createdDate;
  String? updatedDate;
  int? iV;

  BlogCData(
      {this.sId,
        this.categoryId,
        this.authorId,
        this.date,
        this.title,
        this.featuredImage,
        this.mainImage,
        this.briefIntro,
        this.details,
        this.isActive,
        this.isDeleted,
        this.name,
        this.createdDate,
        this.updatedDate,
        this.iV});

  BlogCData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    categoryId = json['category_id'];
    authorId = json['author_id'];
    date = json['date'];
    title = json['title'];
    featuredImage = json['featuredImage'];
    mainImage = json['mainImage'];
    briefIntro = json['briefIntro'];
    details = json['details'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    name = json['name'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['category_id'] = categoryId;
    data['author_id'] = authorId;
    data['date'] = date;
    data['title'] = title;
    data['featuredImage'] = featuredImage;
    data['mainImage'] = mainImage;
    data['briefIntro'] = briefIntro;
    data['details'] = details;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['name'] = name;
    data['__v'] = iV;
    return data;
  }
}

class RelatedBlogs {
  String? blogId;
  String? authorId;
  String? blogCategoryId;
  String? title;
  String? name;
  String? date;
  String? briefIntro;
  String? details;
  String? mainImage;
  String? featuredImage;

  RelatedBlogs(
      {this.blogId,
        this.authorId,
        this.blogCategoryId,
        this.title,
        this.name,
        this.date,
        this.briefIntro,
        this.details,
        this.mainImage,
        this.featuredImage});

  RelatedBlogs.fromJson(Map<String, dynamic> json) {
    blogId = json['blog_id'];
    authorId = json['author_id'];
    blogCategoryId = json['blog_category_id'];
    title = json['title'];
    name = json['name'];
    date = json['date'];
    briefIntro = json['briefIntro'];
    details = json['details'];
    mainImage = json['mainImage'];
    featuredImage = json['featuredImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['blog_id'] = blogId;
    data['author_id'] = authorId;
    data['blog_category_id'] = blogCategoryId;
    data['title'] = title;
    data['name'] = name;
    data['date'] = date;
    data['briefIntro'] = briefIntro;
    data['details'] = details;
    data['mainImage'] = mainImage;
    data['featuredImage'] = featuredImage;
    return data;
  }
}
