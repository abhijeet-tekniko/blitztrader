class Strategy {
  final String strategyId;
  final String strategyName;
  final String strategyInstanceId;
  final String strategyInstanceName;
  final String exchangeClientId;
  final int instrumentId;
  final String ivName;
  final String exchangeSegment;
  final String instrumentName;
  final int nonAckBuyQuantity;
  final int nonAckSellQuantity;
  final int openBuyQuantity;
  final int openSellQuantity;
  final int shortPosition;
  final int longPosition;
  final int netPosition;
  final int netPositionInLot;
  final int orderCount;
  final int tradeCount;
  final int previousNetPosition;
  final double tradeBuyValue;
  final double tradeSellValue;
  final double tradeNetValue;
  final double avgBuy;
  final double avgSell;
  final double avgNet;
  final double opBuyPrice;
  final double opSellPrice;
  final double exposure;
  final double unRealized;
  final double realized;
  final double lastTradedPrice;
  final double openPositionTradeValue;
  final double turnoverValue;
  final double turnoverValueOptions;

  Strategy({
    required this.strategyId,
    required this.strategyName,
    required this.strategyInstanceId,
    required this.strategyInstanceName,
    required this.exchangeClientId,
    required this.instrumentId,
    required this.ivName,
    required this.exchangeSegment,
    required this.instrumentName,
    required this.nonAckBuyQuantity,
    required this.nonAckSellQuantity,
    required this.openBuyQuantity,
    required this.openSellQuantity,
    required this.shortPosition,
    required this.longPosition,
    required this.netPosition,
    required this.netPositionInLot,
    required this.orderCount,
    required this.tradeCount,
    required this.previousNetPosition,
    required this.tradeBuyValue,
    required this.tradeSellValue,
    required this.tradeNetValue,
    required this.avgBuy,
    required this.avgSell,
    required this.avgNet,
    required this.opBuyPrice,
    required this.opSellPrice,
    required this.exposure,
    required this.unRealized,
    required this.realized,
    required this.lastTradedPrice,
    required this.openPositionTradeValue,
    required this.turnoverValue,
    required this.turnoverValueOptions,
  });

  factory Strategy.fromJson(Map<String, dynamic> json) {
    return Strategy(
      strategyId: json['strategyId'],
      strategyName: json['strategyName'],
      strategyInstanceId: json['strategyInstanceId'],
      strategyInstanceName: json['strategyInstanceName'],
      exchangeClientId: json['exchangeClientId'],
      instrumentId: json['instrumentId'],
      ivName: json['ivName'],
      exchangeSegment: json['exchangeSegment'],
      instrumentName: json['instrumentName'],
      nonAckBuyQuantity: json['nonAckBuyQuantity'],
      nonAckSellQuantity: json['nonAckSellQuantity'],
      openBuyQuantity: json['openBuyQuantity'],
      openSellQuantity: json['openSellQuantity'],
      shortPosition: json['shortPosition'],
      longPosition: json['longPosition'],
      netPosition: json['netPosition'],
      netPositionInLot: json['netPositionInLot'],
      orderCount: json['orderCount'],
      tradeCount: json['tradeCount'],
      previousNetPosition: json['previousNetPosition'],
      tradeBuyValue: (json['tradeBuyValue'] as num).toDouble(),
      tradeSellValue: (json['tradeSellValue'] as num).toDouble(),
      tradeNetValue: (json['tradeNetValue'] as num).toDouble(),
      avgBuy: (json['avgBuy'] as num).toDouble(),
      avgSell: (json['avgSell'] as num).toDouble(),
      avgNet: (json['avgNet'] as num).toDouble(),
      opBuyPrice: (json['opBuyPrice'] as num).toDouble(),
      opSellPrice: (json['opSellPrice'] as num).toDouble(),
      exposure: (json['exposure'] as num).toDouble(),
      unRealized: (json['unRealized'] as num).toDouble(),
      realized: (json['realized'] as num).toDouble(),
      lastTradedPrice: (json['lastTradedPrice'] as num).toDouble(),
      openPositionTradeValue: (json['openPositionTradeValue'] as num).toDouble(),
      turnoverValue: (json['turnoverValue'] as num).toDouble(),
      turnoverValueOptions: (json['turnoverValueOptions'] as num).toDouble(),
    );
  }
}
