class OrderHistoryModal {
  String? message;
  List<OrderHistoryList>? orderHistoryList;

  OrderHistoryModal({this.message, this.orderHistoryList});

  OrderHistoryModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      orderHistoryList = <OrderHistoryList>[];
      json['data'].forEach((v) {
        orderHistoryList!.add(OrderHistoryList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (orderHistoryList != null) {
      data['data'] = orderHistoryList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrderHistoryList {
  String? orderId;
  String? orderIdShowOnUi;
  String? packageName;
  String? date;
  String? transactionId;
  String? invoiceLink;
  String? amount;

  OrderHistoryList({
    this.orderId,
    this.orderIdShowOnUi,
    this.packageName,
    this.date,
    this.transactionId,
    this.invoiceLink,
    this.amount,
  });

  OrderHistoryList.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderIdShowOnUi = json['orderId'];
    packageName = json['packageName'];
    date = json['date'];
    transactionId = json['transaction_id'];
    invoiceLink = json['invoiceLink'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['order_id'] = orderId;
    data['orderId'] = orderIdShowOnUi;
    data['packageName'] = packageName;
    data['date'] = date;
    data['transaction_id'] = transactionId;
    data['invoiceLink'] = invoiceLink;
    data['amount'] = amount;
    return data;
  }
}
