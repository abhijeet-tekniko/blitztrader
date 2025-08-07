class GetTradesModel {
  String? status;
  String? message;
  List<Trades>? data;

  GetTradesModel({this.status, this.message, this.data});

  GetTradesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Trades>[];
      json['data'].forEach((v) {
        data!.add(Trades.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Trades {
  String? id;
  String? entityId;
  String? strategyId;
  String? strategyInstanceId;
  String? strategyInstanceName;
  String? strategyName;
  String? ivObjectName;
  String? instrumentId;
  String? exchangeSegment;
  String? exchangeInstrumentId;
  String? instrumentName;
  String? instrumentType;
  String? blitzOrderId;
  String? exchangeOrderId;
  String? executionId;
  String? account;
  String? clientId;
  String? orderType;
  String? orderSide;
  String? orderStatus;
  String? orderQuantity;
  String? orderPrice;
  String? orderStopPrice;
  String? orderTriggerPrice;
  String? lastTradedQuantity;
  String? lastTradedPrice;
  String? cumulativeQuantity;
  String? leavesQuantity;
  String? tif;
  String? orderExpiryDate;
  String? orderDisclosedQuantity;
  String? minimumQuantity;
  String? orderGeneratedDateTime;
  String? lastRequestDateTime;
  String? exchangeTransactTime;
  String? orderModificationCount;
  String? orderTradeCount;
  String? averageTradedPrice;
  String? averageTradedValue;
  bool? isFictiveOrder;
  String? rejectType;
  String? rejectTypeReason;
  String? orderTag;
  String? ctclId;
  String? algoId;
  String? algoCategoryId;
  String? clearingFirmId;
  String? panId;
  bool? isOrderCompleted;
  String? userText;
  String? executionType;
  String? strategyTag;
  String? sequenceNumber;

  Trades(
      {this.id,
      this.entityId,
      this.strategyId,
      this.strategyInstanceId,
      this.strategyInstanceName,
      this.strategyName,
      this.ivObjectName,
      this.instrumentId,
      this.exchangeSegment,
      this.exchangeInstrumentId,
      this.instrumentName,
      this.instrumentType,
      this.blitzOrderId,
      this.exchangeOrderId,
      this.executionId,
      this.account,
      this.clientId,
      this.orderType,
      this.orderSide,
      this.orderStatus,
      this.orderQuantity,
      this.orderPrice,
      this.orderStopPrice,
      this.orderTriggerPrice,
      this.lastTradedQuantity,
      this.lastTradedPrice,
      this.cumulativeQuantity,
      this.leavesQuantity,
      this.tif,
      this.orderExpiryDate,
      this.orderDisclosedQuantity,
      this.minimumQuantity,
      this.orderGeneratedDateTime,
      this.lastRequestDateTime,
      this.exchangeTransactTime,
      this.orderModificationCount,
      this.orderTradeCount,
      this.averageTradedPrice,
      this.averageTradedValue,
      this.isFictiveOrder,
      this.rejectType,
      this.rejectTypeReason,
      this.orderTag,
      this.ctclId,
      this.algoId,
      this.algoCategoryId,
      this.clearingFirmId,
      this.panId,
      this.isOrderCompleted,
      this.userText,
      this.executionType,
      this.strategyTag,
      this.sequenceNumber});

  Trades.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    entityId = json['entityId'].toString();
    strategyId = json['strategyId'].toString();
    strategyInstanceId = json['strategyInstanceId'].toString();
    strategyInstanceName = json['strategyInstanceName'].toString();
    strategyName = json['strategyName'].toString();
    ivObjectName = json['ivObjectName'].toString();
    instrumentId = json['instrumentId'].toString();
    exchangeSegment = json['exchangeSegment'].toString();
    exchangeInstrumentId = json['exchangeInstrumentId'].toString();
    instrumentName = json['instrumentName'].toString();
    instrumentType = json['instrumentType'].toString();
    blitzOrderId = json['blitzOrderId'].toString();
    exchangeOrderId = json['exchangeOrderId'].toString();
    executionId = json['executionId'].toString();
    account = json['account'].toString();
    clientId = json['clientId'].toString();
    orderType = json['orderType'].toString();
    orderSide = json['orderSide'].toString();
    orderStatus = json['orderStatus'].toString();
    orderQuantity = json['orderQuantity'].toString();
    orderPrice = json['orderPrice'].toString();
    orderStopPrice = json['orderStopPrice'].toString();
    orderTriggerPrice = json['orderTriggerPrice'].toString();
    lastTradedQuantity = json['lastTradedQuantity'].toString();
    lastTradedPrice = json['lastTradedPrice'].toString();
    cumulativeQuantity = json['cumulativeQuantity'].toString();
    leavesQuantity = json['leavesQuantity'].toString();
    tif = json['tif'].toString();
    orderExpiryDate = json['orderExpiryDate'].toString();
    orderDisclosedQuantity = json['orderDisclosedQuantity'].toString();
    minimumQuantity = json['minimumQuantity'].toString();
    orderGeneratedDateTime = json['orderGeneratedDateTime'].toString();
    lastRequestDateTime = json['lastRequestDateTime'].toString();
    exchangeTransactTime = json['exchangeTransactTime'].toString();
    orderModificationCount = json['orderModificationCount'].toString();
    orderTradeCount = json['orderTradeCount'].toString();
    averageTradedPrice = json['averageTradedPrice'].toString();
    averageTradedValue = json['averageTradedValue'].toString();
    isFictiveOrder = json['isFictiveOrder'];
    rejectType = json['rejectType'].toString();
    rejectTypeReason = json['rejectTypeReason'].toString();
    orderTag = json['orderTag'].toString();
    ctclId = json['ctclId'].toString();
    algoId = json['algoId'].toString();
    algoCategoryId = json['algoCategoryId'].toString();
    clearingFirmId = json['clearingFirmId'].toString();
    panId = json['panId'].toString();
    isOrderCompleted = json['isOrderCompleted'];
    userText = json['userText'].toString();
    executionType = json['executionType'].toString();
    strategyTag = json['strategyTag'].toString();
    sequenceNumber = json['sequenceNumber'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['entityId'] = entityId;
    data['strategyId'] = strategyId;
    data['strategyInstanceId'] = strategyInstanceId;
    data['strategyInstanceName'] = strategyInstanceName;
    data['strategyName'] = strategyName;
    data['ivObjectName'] = ivObjectName;
    data['instrumentId'] = instrumentId;
    data['exchangeSegment'] = exchangeSegment;
    data['exchangeInstrumentId'] = exchangeInstrumentId;
    data['instrumentName'] = instrumentName;
    data['instrumentType'] = instrumentType;
    data['blitzOrderId'] = blitzOrderId;
    data['exchangeOrderId'] = exchangeOrderId;
    data['executionId'] = executionId;
    data['account'] = account;
    data['clientId'] = clientId;
    data['orderType'] = orderType;
    data['orderSide'] = orderSide;
    data['orderStatus'] = orderStatus;
    data['orderQuantity'] = orderQuantity;
    data['orderPrice'] = orderPrice;
    data['orderStopPrice'] = orderStopPrice;
    data['orderTriggerPrice'] = orderTriggerPrice;
    data['lastTradedQuantity'] = lastTradedQuantity;
    data['lastTradedPrice'] = lastTradedPrice;
    data['cumulativeQuantity'] = cumulativeQuantity;
    data['leavesQuantity'] = leavesQuantity;
    data['tif'] = tif;
    data['orderExpiryDate'] = orderExpiryDate;
    data['orderDisclosedQuantity'] = orderDisclosedQuantity;
    data['minimumQuantity'] = minimumQuantity;
    data['orderGeneratedDateTime'] = orderGeneratedDateTime;
    data['lastRequestDateTime'] = lastRequestDateTime;
    data['exchangeTransactTime'] = exchangeTransactTime;
    data['orderModificationCount'] = orderModificationCount;
    data['orderTradeCount'] = orderTradeCount;
    data['averageTradedPrice'] = averageTradedPrice;
    data['averageTradedValue'] = averageTradedValue;
    data['isFictiveOrder'] = isFictiveOrder;
    data['rejectType'] = rejectType;
    data['rejectTypeReason'] = rejectTypeReason;
    data['orderTag'] = orderTag;
    data['ctclId'] = ctclId;
    data['algoId'] = algoId;
    data['algoCategoryId'] = algoCategoryId;
    data['clearingFirmId'] = clearingFirmId;
    data['panId'] = panId;
    data['isOrderCompleted'] = isOrderCompleted;
    data['userText'] = userText;
    data['executionType'] = executionType;
    data['strategyTag'] = strategyTag;
    data['sequenceNumber'] = sequenceNumber;
    return data;
  }
}
