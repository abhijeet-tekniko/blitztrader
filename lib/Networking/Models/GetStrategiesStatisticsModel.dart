class GetStrategiesStatisticsModel {
  String? status;
  String? message;
  List<StrategiesStatistics>? data;

  GetStrategiesStatisticsModel({this.status, this.message, this.data});

  GetStrategiesStatisticsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <StrategiesStatistics>[];
      json['data'].forEach((v) {
        data!.add(new StrategiesStatistics.fromJson(v));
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

class StrategiesStatistics {
  String? strategyId;
  String? strategyName;
  String? strategyInstanceId;
  String? strategyInstanceName;
  String? exchangeClientId;
  String? instrumentId;
  String? ivName;
  String? exchangeSegment;
  String? instrumentName;
  String? nonAckBuyQuantity;
  String? nonAckSellQuantity;
  String? openBuyQuantity;
  String? openSellQuantity;
  String? shortPosition;
  String? longPosition;
  String? netPosition;
  String? netPositionInLot;
  String? orderCount;
  String? tradeCount;
  String? previousNetPosition;
  String? tradeBuyValue;
  String? tradeSellValue;
  String? tradeNetValue;
  String? avgBuy;
  String? avgSell;
  String? avgNet;
  String? opBuyPrice;
  String? opSellPrice;
  String? exposure;
  String? unRealized;
  String? realized;
  String? lastTradedPrice;
  String? prevLTP;
  String? openPositionTradeValue;
  String? turnoverValue;
  String? turnoverValueOptions;
  String? MTM;

  StrategiesStatistics(
      {this.strategyId,
      this.strategyName,
      this.strategyInstanceId,
      this.strategyInstanceName,
      this.exchangeClientId,
      this.instrumentId,
      this.ivName,
      this.exchangeSegment,
      this.instrumentName,
      this.nonAckBuyQuantity,
      this.nonAckSellQuantity,
      this.openBuyQuantity,
      this.openSellQuantity,
      this.shortPosition,
      this.longPosition,
      this.netPosition,
      this.netPositionInLot,
      this.orderCount,
      this.tradeCount,
      this.previousNetPosition,
      this.tradeBuyValue,
      this.tradeSellValue,
      this.tradeNetValue,
      this.avgBuy,
      this.avgSell,
      this.avgNet,
      this.opBuyPrice,
      this.opSellPrice,
      this.exposure,
      this.unRealized,
      this.realized,
      this.lastTradedPrice,
      this.openPositionTradeValue,
      this.turnoverValue,
      this.turnoverValueOptions});

  StrategiesStatistics.fromJson(Map<String, dynamic> json) {
    strategyId = json['strategyId'].toString();
    strategyName = json['strategyName'].toString();
    strategyInstanceId = json['strategyInstanceId'].toString();
    strategyInstanceName = json['strategyInstanceName'].toString();
    exchangeClientId = json['exchangeClientId'].toString();
    instrumentId = json['instrumentId'].toString();
    ivName = json['ivName'].toString();
    exchangeSegment = json['exchangeSegment'].toString();
    instrumentName = json['instrumentName'].toString();
    nonAckBuyQuantity = json['nonAckBuyQuantity'].toString();
    nonAckSellQuantity = json['nonAckSellQuantity'].toString();
    openBuyQuantity = json['openBuyQuantity'].toString();
    openSellQuantity = json['openSellQuantity'].toString();
    shortPosition = json['shortPosition'].toString();
    longPosition = json['longPosition'].toString();
    netPosition = json['netPosition'].toString();
    netPositionInLot = json['netPositionInLot'].toString();
    orderCount = json['orderCount'].toString();
    tradeCount = json['tradeCount'].toString();
    previousNetPosition = json['previousNetPosition'].toString();
    tradeBuyValue = json['tradeBuyValue'].toString();
    tradeSellValue = json['tradeSellValue'].toString();
    tradeNetValue = json['tradeNetValue'].toString();
    avgBuy = json['avgBuy'].toString();
    avgSell = json['avgSell'].toString();
    avgNet = json['avgNet'].toString();
    opBuyPrice = json['opBuyPrice'].toString();
    opSellPrice = json['opSellPrice'].toString();
    exposure = json['exposure'].toString();
    unRealized = json['unRealized'].toString();
    realized = json['realized'].toString();
    lastTradedPrice = json['lastTradedPrice'].toString();
    openPositionTradeValue = json['openPositionTradeValue'].toString();
    turnoverValue = json['turnoverValue'].toString();
    turnoverValueOptions = json['turnoverValueOptions'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['strategyId'] = strategyId;
    data['strategyName'] = strategyName;
    data['strategyInstanceId'] = strategyInstanceId;
    data['strategyInstanceName'] = strategyInstanceName;
    data['exchangeClientId'] = exchangeClientId;
    data['instrumentId'] = instrumentId;
    data['ivName'] = ivName;
    data['exchangeSegment'] = exchangeSegment;
    data['instrumentName'] = instrumentName;
    data['nonAckBuyQuantity'] = nonAckBuyQuantity;
    data['nonAckSellQuantity'] = nonAckSellQuantity;
    data['openBuyQuantity'] = openBuyQuantity;
    data['openSellQuantity'] = openSellQuantity;
    data['shortPosition'] = shortPosition;
    data['longPosition'] = longPosition;
    data['netPosition'] = netPosition;
    data['netPositionInLot'] = netPositionInLot;
    data['orderCount'] = orderCount;
    data['tradeCount'] = tradeCount;
    data['previousNetPosition'] = previousNetPosition;
    data['tradeBuyValue'] = tradeBuyValue;
    data['tradeSellValue'] = tradeSellValue;
    data['tradeNetValue'] = tradeNetValue;
    data['avgBuy'] = avgBuy;
    data['avgSell'] = avgSell;
    data['avgNet'] = avgNet;
    data['opBuyPrice'] = opBuyPrice;
    data['opSellPrice'] = opSellPrice;
    data['exposure'] = exposure;
    data['unRealized'] = unRealized;
    data['realized'] = realized;
    data['lastTradedPrice'] = lastTradedPrice;
    data['openPositionTradeValue'] = openPositionTradeValue;
    data['turnoverValue'] = turnoverValue;
    data['turnoverValueOptions'] = turnoverValueOptions;
    return data;
  }
}