class CartModal {
  String? message;
  int? cartCount;
  List<CartList>? cartList;
  CartSummary? summary;

  CartModal({this.message, this.cartCount, this.cartList, this.summary});

  CartModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    cartCount = json['cartCount'];
    if (json['cartList'] != null) {
      cartList = <CartList>[];
      json['cartList'].forEach((v) {
        cartList!.add(CartList.fromJson(v));
      });
    }
    summary =
    json['summary'] != null ? CartSummary.fromJson(json['summary']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['cartCount'] = cartCount;
    if (cartList != null) {
      data['cartList'] = cartList!.map((v) => v.toJson()).toList();
    }
    if (summary != null) {
      data['summary'] = summary!.toJson();
    }
    return data;
  }
}

class CartList {
  String? cartId;
  String? packageId;
  String? packageName;
  String? actualPrice;
  String? discountedPrice;
  String? discountCoordinator;
  String? mainImage;
  String? userId;

  CartList(
      {this.cartId,
        this.packageId,
        this.packageName,
        this.actualPrice,
        this.discountedPrice,
        this.discountCoordinator,
        this.mainImage,
        this.userId});

  CartList.fromJson(Map<String, dynamic> json) {
    cartId = json['cart_id'];
    packageId = json['package_id'];
    packageName = json['packageName'];
    actualPrice = json['actualPrice'];
    discountedPrice = json['discountedPrice'];
    discountCoordinator = json['discountCoordinator'];
    mainImage = json['mainImage'];
    userId = json['user_id'];
  }

  // CartList.fromJson(Map<String, dynamic> json) {
  //   cartId = json['cart_id'];
  //   packageId = json['package_id'];
  //   packageName = json['packageName'];
  //   actualPrice = _convertToIntString(json['actualPrice']);
  //   discountedPrice = _convertToIntString(json['discountedPrice']);
  //   discountCoordinator = _convertToIntString(json['discountCoordinator']);
  //   mainImage = json['mainImage'];
  //   userId = json['user_id'];
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cart_id'] = cartId;
    data['package_id'] = packageId;
    data['packageName'] = packageName;
    data['actualPrice'] = actualPrice;
    data['discountedPrice'] = discountedPrice;
    data['discountCoordinator'] = discountCoordinator;
    data['mainImage'] = mainImage;
    data['user_id'] = userId;
    return data;
  }

  // Helper method to convert a double string to an int string
  // String? _convertToIntString(String? price) {
  //   if (price == null) return null;
  //   return double.tryParse(price)?.toInt().toString();
  // }
  
}

class CartSummary {
  String? subTotal;
  String? discountAmt;
  String? grandTotalCoordinator;
  String? grandTotal;

  CartSummary({
    this.subTotal,
    this.discountAmt,
    this.grandTotalCoordinator,
    this.grandTotal,
  });

  CartSummary.fromJson(Map<String, dynamic> json) {
    subTotal = json['subTotal'];
    discountAmt = json['discountAmt'];
    grandTotalCoordinator = json['grandTotalCoordinator'];
    grandTotal = json['grandTotal'];
  }

  // CartSummary.fromJson(Map<String, dynamic> json) {
  //   subTotal = _convertToIntString(json['subTotal']);
  //   discountAmt = _convertToIntString(json['discountAmt']);
  //   grandTotalCoordinator = _convertToIntString(json['grandTotalCoordinator']);
  //   grandTotal = _convertToIntString(json['grandTotal']);
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subTotal'] = subTotal;
    data['discountAmt'] = discountAmt;
    data['grandTotalCoordinator'] = grandTotalCoordinator;
    data['grandTotal'] = grandTotal;
    return data;
  }

  // Helper method to convert a double string to an int string
  // String? _convertToIntString(String? price) {
  //   if (price == null) return null;
  //   return double.tryParse(price)?.toInt().toString();
  // }
  
}
