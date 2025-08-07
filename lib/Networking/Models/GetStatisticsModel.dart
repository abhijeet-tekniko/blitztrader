class GetStatisticsModel {
  String? status;
  String? message;
  List<Statistics>? data;

  GetStatisticsModel({this.status, this.message, this.data});

  GetStatisticsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Statistics>[];
      json['data'].forEach((v) {
        data!.add(new Statistics.fromJson(v));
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

class Statistics {
  String? clientId;
  String? rmsEntityCode;
  int? instrumentId;
  String? exchangeSegment;
  String? instrumentName;
  int? nonAckBuyQuantity;
  int? nonAckSellQuantity;
  int? openBuyQuantity;
  int? openSellQuantity;
  int? shortPosition;
  int? longPosition;
  int? netPosition;
  int? netPositionInLot;
  int? orderCount;
  int? tradeCount;
  int? previousNetPosition;
  String? tradeBuyValue;
  String? tradeSellValue;
  String? tradeNetValue;
  String? avgBuy;
  String? avgSell;
  String? avgNet;
  String? exposure;
  String? unRealized;
  String? realized;
  String? lastTradedPrice;
  String? openPositionTradeValue;
  String? turnoverValue;
  int? turnoverValueOptions;

  Statistics(
      {this.clientId,
      this.rmsEntityCode,
      this.instrumentId,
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
      this.exposure,
      this.unRealized,
      this.realized,
      this.lastTradedPrice,
      this.openPositionTradeValue,
      this.turnoverValue,
      this.turnoverValueOptions});

  Statistics.fromJson(Map<String, dynamic> json) {
    clientId = json['clientId'];
    rmsEntityCode = json['rmsEntityCode'];
    instrumentId = json['instrumentId'];
    exchangeSegment = json['exchangeSegment'];
    instrumentName = json['instrumentName'];
    nonAckBuyQuantity = json['nonAckBuyQuantity'];
    nonAckSellQuantity = json['nonAckSellQuantity'];
    openBuyQuantity = json['openBuyQuantity'];
    openSellQuantity = json['openSellQuantity'];
    shortPosition = json['shortPosition'];
    longPosition = json['longPosition'];
    netPosition = json['netPosition'];
    netPositionInLot = json['netPositionInLot'];
    orderCount = json['orderCount'];
    tradeCount = json['tradeCount'];
    previousNetPosition = json['previousNetPosition'];
    tradeBuyValue = json['tradeBuyValue'].toString();
    tradeSellValue = json['tradeSellValue'].toString();
    tradeNetValue = json['tradeNetValue'].toString();
    avgBuy = json['avgBuy'].toString();
    avgSell = json['avgSell'].toString();
    avgNet = json['avgNet'].toString();
    exposure = json['exposure'].toString();
    unRealized = json['unRealized'].toString();
    realized = json['realized'].toString();
    lastTradedPrice = json['lastTradedPrice'].toString();
    openPositionTradeValue = json['openPositionTradeValue'].toString();
    turnoverValue = json['turnoverValue'].toString();
    turnoverValueOptions = json['turnoverValueOptions'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['clientId'] = clientId;
    data['rmsEntityCode'] = rmsEntityCode;
    data['instrumentId'] = instrumentId;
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