class BlogDataModal {
  String? message;
  BlogDataG? data;
  int? availableDataCount;

  BlogDataModal({this.message, this.data, this.availableDataCount});

  BlogDataModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? BlogDataG.fromJson(json['data']) : null;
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

class BlogDataG {
  List<BlogCategoryData>? blogCategoryData;
  List<BlogData>? blogData;

  BlogDataG({this.blogCategoryData, this.blogData});

  BlogDataG.fromJson(Map<String, dynamic> json) {
    if (json['blogCategoryData'] != null) {
      blogCategoryData = <BlogCategoryData>[];
      json['blogCategoryData'].forEach((v) {
        blogCategoryData!.add(BlogCategoryData.fromJson(v));
      });
    }
    if (json['BlogData'] != null) {
      blogData = <BlogData>[];
      json['BlogData'].forEach((v) {
        blogData!.add(BlogData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (blogCategoryData != null) {
      data['blogCategoryData'] =
          blogCategoryData!.map((v) => v.toJson()).toList();
    }
    if (blogData != null) {
      data['BlogData'] = blogData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BlogCategoryData {
  String? blogCategoryId;
  String? categoryName;

  BlogCategoryData({this.blogCategoryId, this.categoryName});

  BlogCategoryData.fromJson(Map<String, dynamic> json) {
    blogCategoryId = json['blog_Category_id'];
    categoryName = json['categoryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['blog_Category_id'] = blogCategoryId;
    data['categoryName'] = categoryName;
    return data;
  }
}

class BlogData {
  String? blogId;
  String? authorId;
  String? blogCategoryId;
  String? title;
  String? date;
  String? name;
  String? briefIntro;
  String? details;
  String? mainImage;
  String? featuredImage;

  BlogData(
      {this.blogId,
        this.authorId,
        this.blogCategoryId,
        this.title,
        this.date,
        this.name,
        this.briefIntro,
        this.details,
        this.mainImage,
        this.featuredImage});

  BlogData.fromJson(Map<String, dynamic> json) {
    blogId = json['blog_id'];
    authorId = json['author_id'];
    blogCategoryId = json['blog_category_id'];
    title = json['title'];
    date = json['date'];
    name = json['name'];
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
    data['date'] = date;
    data['name'] = name;
    data['briefIntro'] = briefIntro;
    data['details'] = details;
    data['mainImage'] = mainImage;
    data['featuredImage'] = featuredImage;
    return data;
  }
}
