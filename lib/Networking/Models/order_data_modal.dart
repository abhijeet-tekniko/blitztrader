// class OrderDataModal {
//   String? message;
//   OrderData? orderData;
//
//   OrderDataModal({this.message, this.orderData});
//
//   OrderDataModal.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     orderData = json['orderData'] != null
//         ? OrderData.fromJson(json['orderData'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['message'] = message;
//     if (orderData != null) {
//       data['orderData'] = orderData!.toJson();
//     }
//     return data;
//   }
// }
//
// class OrderData {
//   int? amount;
//   int? amountDue;
//   int? amountPaid;
//   int? attempts;
//   int? createdAt;
//   String? currency;
//   String? entity;
//   String? id;
//   String? receipt;
//   String? status;
//
//   OrderData(
//       {this.amount,
//         this.amountDue,
//         this.amountPaid,
//         this.attempts,
//         this.createdAt,
//         this.currency,
//         this.entity,
//         this.id,
//
//         this.receipt,
//         this.status});
//
//   OrderData.fromJson(Map<String, dynamic> json) {
//     amount = json['amount'];
//     amountDue = json['amount_due'];
//     amountPaid = json['amount_paid'];
//     attempts = json['attempts'];
//     createdAt = json['created_at'];
//     currency = json['currency'];
//     entity = json['entity'];
//     id = json['id'];
//     receipt = json['receipt'];
//     status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['amount'] = amount;
//     data['amount_due'] = amountDue;
//     data['amount_paid'] = amountPaid;
//     data['attempts'] = attempts;
//     data['created_at'] = createdAt;
//     data['currency'] = currency;
//     data['entity'] = entity;
//     data['id'] = id;
//     data['receipt'] = receipt;
//     data['status'] = status;
//     return data;
//   }
// }

class OrderDataModal {
  int? amount;
  int? amountDue;
  int? amountPaid;
  int? attempts;
  int? createdAt;
  String? currency;
  String? entity;
  String? id;
  Notes? notes;
  Null? offerId;
  String? receipt;

  OrderDataModal(
      {this.amount,
        this.amountDue,
        this.amountPaid,
        this.attempts,
        this.createdAt,
        this.currency,
        this.entity,
        this.id,
        this.notes,
        this.offerId,
        this.receipt});

  OrderDataModal.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    amountDue = json['amount_due'];
    amountPaid = json['amount_paid'];
    attempts = json['attempts'];
    createdAt = json['created_at'];
    currency = json['currency'];
    entity = json['entity'];
    id = json['id'];
    notes = json['notes'] != null ? Notes.fromJson(json['notes']) : null;
    offerId = json['offer_id'];
    receipt = json['receipt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['amount'] = amount;
    data['amount_due'] = amountDue;
    data['amount_paid'] = amountPaid;
    data['attempts'] = attempts;
    data['created_at'] = createdAt;
    data['currency'] = currency;
    data['entity'] = entity;
    data['id'] = id;
    if (notes != null) {
      data['notes'] = notes!.toJson();
    }
    data['offer_id'] = offerId;
    data['receipt'] = receipt;
    return data;
  }
}

class Notes {
  String? referralCode;
  String? type;
  String? userId;

  Notes({this.referralCode, this.type, this.userId});

  Notes.fromJson(Map<String, dynamic> json) {
    referralCode = json['referralCode'];
    type = json['type'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['referralCode'] = referralCode;
    data['type'] = type;
    data['userId'] = userId;
    return data;
  }
}