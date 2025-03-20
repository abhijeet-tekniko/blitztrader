import 'dart:ffi';

class PackageModal {
  String? message;
  List<Packages>? packages;

  PackageModal({this.message, this.packages});

  PackageModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['packages'] != null) {
      packages = <Packages>[];
      json['packages'].forEach((v) {
        packages!.add(Packages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (packages != null) {
      data['packages'] = packages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Packages {
  String? packageId;
  String? packageName;
  String? actualPrice;
  bool? isPurchased;
  String? discountedPrice;
  String? featuredImage;
  String? mainImage;
  String? discountCoordinator;

  Packages(
      {this.packageId,
        this.packageName,
        this.actualPrice,
        this.isPurchased,
        this.discountedPrice,
        this.featuredImage,
        this.mainImage,
        this.discountCoordinator});

  Packages.fromJson(Map<String, dynamic> json) {
    packageId = json['package_id'];
    packageName = json['packageName'];
    actualPrice = json['actualPrice'];
    isPurchased = json['isPurchased'];
    discountedPrice = json['discountedPrice'];
    featuredImage = json['featuredImage'];
    mainImage = json['mainImage'];
    discountCoordinator = json['discountCoordinator'];
  }

  // Packages.fromJson(Map<String, dynamic> json) {
  //   packageId = json['package_id'];
  //   packageName = json['packageName'];
  //   actualPrice = _convertToIntString(json['actualPrice']);
  //   discountedPrice = _convertToIntString(json['discountedPrice']);
  //   featuredImage = json['featuredImage'];
  //   mainImage = json['mainImage'];
  //   discountCoordinator = json['discountCoordinator'];
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['package_id'] = packageId;
    data['packageName'] = packageName;
    data['actualPrice'] = actualPrice;
    data['isPurchased'] = isPurchased;
    data['discountedPrice'] = discountedPrice;
    data['featuredImage'] = featuredImage;
    data['mainImage'] = mainImage;
    data['discountCoordinator'] = discountCoordinator;
    return data;
  }

  // Helper method to convert a double string to an int string
  // String? _convertToIntString(String? price) {
  //   if (price == null) return null;
  //   return double.tryParse(price)?.toInt().toString();
  // }
}

