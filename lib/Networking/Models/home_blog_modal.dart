class HomeBlogsModal {
  int? availableDataCount;
  List<HomeBlogs>? homeBlogs;

  HomeBlogsModal({this.availableDataCount, this.homeBlogs});

  HomeBlogsModal.fromJson(Map<String, dynamic> json) {
    availableDataCount = json['availableDataCount'];
    if (json['blogs'] != null) {
      homeBlogs = <HomeBlogs>[];
      json['blogs'].forEach((v) {
        homeBlogs!.add(HomeBlogs.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['availableDataCount'] = availableDataCount;
    if (homeBlogs != null) {
      data['blogs'] = homeBlogs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HomeBlogs {
  String? blogId;
  String? categoryId;
  String? categoryName;
  String? title;
  String? date;
  String? briefIntro;
  String? details;
  String? mainImage;
  String? featuredImage;
  bool? isActive;
  bool? isDeleted;
  String? authorId;
  String? name;

  HomeBlogs(
      {this.blogId,
        this.categoryId,
        this.categoryName,
        this.title,
        this.date,
        this.briefIntro,
        this.details,
        this.mainImage,
        this.featuredImage,
        this.isActive,
        this.isDeleted,
        this.authorId,
        this.name});

  HomeBlogs.fromJson(Map<String, dynamic> json) {
    blogId = json['blog_id'];
    categoryId = json['category_id'];
    categoryName = json['categoryName'];
    title = json['title'];
    date = json['date'];
    briefIntro = json['briefIntro'];
    details = json['details'];
    mainImage = json['mainImage'];
    featuredImage = json['featuredImage'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    authorId = json['author_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['blog_id'] = blogId;
    data['category_id'] = categoryId;
    data['categoryName'] = categoryName;
    data['title'] = title;
    data['date'] = date;
    data['briefIntro'] = briefIntro;
    data['details'] = details;
    data['mainImage'] = mainImage;
    data['featuredImage'] = featuredImage;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['author_id'] = authorId;
    data['name'] = name;
    return data;
  }
}
