class PackageDetailModal {
  String? message;
  PackageDetails? packageDetails;

  PackageDetailModal({this.message, this.packageDetails});

  PackageDetailModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    packageDetails = json['packageDetails'] != null
        ? PackageDetails.fromJson(json['packageDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (packageDetails != null) {
      data['packageDetails'] = packageDetails!.toJson();
    }
    return data;
  }
}

class PackageDetails {
  String? sId;
  String? packageName;
  int? validityInDays;
  String? actualPrice;
  String? discountedPrice;
  String? discountCoordinator;
  bool? isBharatSAT;
  bool? isPurchased;
  String? featuredImage;
  String? mainImage;
  String? details;
  String? medium;
  String? classId;
  List<MockTests>? mockTests;
  bool? isActive;
  bool? isDeleted;
  String? createdDate;
  String? updatedDate;
  int? iV;

  PackageDetails(
      {this.sId,
        this.packageName,
        this.validityInDays,
        this.actualPrice,
        this.discountedPrice,
        this.discountCoordinator,
        this.isBharatSAT,
        this.isPurchased,
        this.featuredImage,
        this.mainImage,
        this.details,
        this.medium,
        this.classId,
        this.mockTests,
        this.isActive,
        this.isDeleted,
        this.createdDate,
        this.updatedDate,
        this.iV});

  PackageDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    packageName = json['packageName'];
    validityInDays = json['validityInDays'];
    actualPrice = json['actualPrice'];
    discountedPrice = json['discountedPrice'];
    discountCoordinator = json['discountCoordinator'];
    // actualPrice = _convertToIntString(json['actualPrice']);
    // discountedPrice = _convertToIntString(json['discountedPrice']);
    // discountCoordinator = _convertToIntString(json['discountCoordinator']);
    isBharatSAT = json['isBharatSAT'];
    isPurchased = json['isPurchased'];
    featuredImage = json['featuredImage'];
    mainImage = json['mainImage'];
    details = json['details'];
    medium = json['medium'];
    classId = json['class_id'];
    if (json['mockTests'] != null) {
      mockTests = <MockTests>[];
      json['mockTests'].forEach((v) {
        mockTests!.add(MockTests.fromJson(v));
      });
    }
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['packageName'] = packageName;
    data['validityInDays'] = validityInDays;
    data['actualPrice'] = actualPrice;
    data['discountedPrice'] = discountedPrice;
    data['discountCoordinator'] = discountCoordinator;
    data['isBharatSAT'] = isBharatSAT;
    data['isPurchased'] = isPurchased;
    data['featuredImage'] = featuredImage;
    data['mainImage'] = mainImage;
    data['details'] = details;
    data['medium'] = medium;
    data['class_id'] = classId;
    if (mockTests != null) {
      data['mockTests'] = mockTests!.map((v) => v.toJson()).toList();
    }
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['__v'] = iV;
    return data;
  }

  // Helper method to convert a double string to an int string
  // String? _convertToIntString(String? price) {
  //   if (price == null) return null;
  //   return double.tryParse(price)?.toInt().toString();
  // }

}

class MockTests {
  String? mockTest;
  int? numberOfAttempts;
  String? sId;

  MockTests({this.mockTest, this.numberOfAttempts, this.sId});

  MockTests.fromJson(Map<String, dynamic> json) {
    mockTest = json['mockTest'];
    numberOfAttempts = json['numberOfAttempts'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mockTest'] = mockTest;
    data['numberOfAttempts'] = numberOfAttempts;
    data['_id'] = sId;
    return data;
  }
}
