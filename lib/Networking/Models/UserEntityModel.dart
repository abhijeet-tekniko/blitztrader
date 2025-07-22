class UserEntityModel {
  String? status;
  String? message;
  Data? data;

  UserEntityModel({this.status, this.message, this.data});

  UserEntityModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? id;
  String? userId;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? email;
  String? panNumber;
  String? address;
  String? city;
  int? pinCode;
  String? country;
  String? dateOfBirth;
  String? entityType;
  String? clientId;
  String? clientType;
  String? branchName;
  bool? isActivated;
  bool? isSuspended;
  bool? isKYC;
  bool? is2FA;
  bool? is2FAEmail;
  bool? is2FAPhone;
  String? lastUpdated;
  int? riskLevel;
  List<Strategies>? strategies;

  Data({
    this.id,
    this.userId,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.email,
    this.panNumber,
    this.address,
    this.city,
    this.pinCode,
    this.country,
    this.dateOfBirth,
    this.entityType,
    this.clientId,
    this.clientType,
    this.branchName,
    this.isActivated,
    this.isSuspended,
    this.isKYC,
    this.is2FA,
    this.is2FAEmail,
    this.is2FAPhone,
    this.lastUpdated,
    this.riskLevel,
    this.strategies,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    phoneNumber = json['phoneNumber'];
    email = json['email'];
    panNumber = json['panNumber'];
    address = json['address'];
    city = json['city'];
    pinCode = json['pinCode'];
    country = json['country'];
    dateOfBirth = json['dateOfBirth'];
    entityType = json['entityType'];
    clientId = json['clientId'];
    clientType = json['clientType'];
    branchName = json['branchName'];
    isActivated = json['isActivated'];
    isSuspended = json['isSuspended'];
    isKYC = json['isKYC'];
    is2FA = json['is2FA'];
    is2FAEmail = json['is2FAEmail'];
    is2FAPhone = json['is2FAPhone'];
    lastUpdated = json['lastUpdated'];
    riskLevel = json['riskLevel'];

    if (json['strategies'] != null) {
      strategies = <Strategies>[];
      json['strategies'].forEach((v) {
        strategies!.add(Strategies.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userId'] = userId;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['phoneNumber'] = phoneNumber;
    data['email'] = email;
    data['panNumber'] = panNumber;
    data['address'] = address;
    data['city'] = city;
    data['pinCode'] = pinCode;
    data['country'] = country;
    data['dateOfBirth'] = dateOfBirth;
    data['entityType'] = entityType;
    data['clientId'] = clientId;
    data['clientType'] = clientType;
    data['branchName'] = branchName;
    data['isActivated'] = isActivated;
    data['isSuspended'] = isSuspended;
    data['isKYC'] = isKYC;
    data['is2FA'] = is2FA;
    data['is2FAEmail'] = is2FAEmail;
    data['is2FAPhone'] = is2FAPhone;
    data['lastUpdated'] = lastUpdated;
    data['riskLevel'] = riskLevel;

    if (strategies != null) {
      data['strategies'] = strategies!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Strategies {
  String? strategyId;
  String? strategyName;
  int? maxInstances;
  String? algoId;
  String? algoCategoryId;
  bool? isEnabled;

  Strategies(
      {this.strategyId,
      this.strategyName,
      this.maxInstances,
      this.algoId,
      this.algoCategoryId,
      this.isEnabled});

  Strategies.fromJson(Map<String, dynamic> json) {
    strategyId = json['strategyId'];
    strategyName = json['strategyName'];
    maxInstances = json['maxInstances'];
    algoId = json['algoId'];
    algoCategoryId = json['algoCategoryId'];
    isEnabled = json['isEnabled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['strategyId'] = strategyId;
    data['strategyName'] = strategyName;
    data['maxInstances'] = maxInstances;
    data['algoId'] = algoId;
    data['algoCategoryId'] = algoCategoryId;
    data['isEnabled'] = isEnabled;
    return data;
  }
}
