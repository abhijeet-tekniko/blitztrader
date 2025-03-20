class GetPackagesModel {
  List<Package>? package;

  GetPackagesModel({this.package});

  GetPackagesModel.fromJson(Map<String, dynamic> json) {
    if (json['package'] != null) {
      package = <Package>[];
      json['package'].forEach((v) {
        package!.add(Package.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (package != null) {
      data['package'] = package!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Package {
  String? sId;
  String? packageName;
  int? validityInDays;
  int? actualPrice;
  int? discountedPrice;
  String? briefIntro;
  String? details;
  List<MockTests>? mockTests;
  bool? isActive;
  bool? isDeleted;
  String? createdDate;
  String? updatedDate;
  int? iV;
  String? featuredImage;
  String? mainImage;

  Package(
      {this.sId,
        this.packageName,
        this.validityInDays,
        this.actualPrice,
        this.discountedPrice,
        this.briefIntro,
        this.details,
        this.mockTests,
        this.isActive,
        this.isDeleted,
        this.createdDate,
        this.updatedDate,
        this.iV,
        this.featuredImage,
        this.mainImage});

  Package.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    packageName = json['packageName'];
    validityInDays = json['validityInDays'];
    actualPrice = json['actualPrice'];
    discountedPrice = json['discountedPrice'];
    briefIntro = json['briefIntro'];
    details = json['details'];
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
    featuredImage = json['featuredImage'];
    mainImage = json['mainImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['packageName'] = packageName;
    data['validityInDays'] = validityInDays;
    data['actualPrice'] = actualPrice;
    data['discountedPrice'] = discountedPrice;
    data['briefIntro'] = briefIntro;
    data['details'] = details;
    if (mockTests != null) {
      data['mockTests'] = mockTests!.map((v) => v.toJson()).toList();
    }
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['created_date'] = createdDate;
    data['updated_date'] = updatedDate;
    data['__v'] = iV;
    data['featuredImage'] = featuredImage;
    data['mainImage'] = mainImage;
    return data;
  }
}

class MockTests {
  String? mockTestId;
  int? numberOfAttempts;
  String? sId;

  MockTests({this.mockTestId, this.numberOfAttempts, this.sId});

  MockTests.fromJson(Map<String, dynamic> json) {
    mockTestId = json['mockTest_id'];
    numberOfAttempts = json['numberOfAttempts'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mockTest_id'] = mockTestId;
    data['numberOfAttempts'] = numberOfAttempts;
    data['_id'] = sId;
    return data;
  }
}
