class Instrument {
  String? instrumentId;
  String? instrumentName;
  String? exchangeSegment;
  String? exchange;
  String? expiryDate;
  String? instrumentType;
  String? lotSize;
  String? optionType;
  String? priceBandHigh;
  String? priceBandLow;
  String? strikePrice;
  String? symbol;
  String? tickSize;
  String? freezeQty;

  // 🔥 Add dynamic fields for WebSocket live data
  double? lastPrice;
  double? openPrice;
  double? highPrice;
  double? lowPrice;
  double? closePrice;
  double? yearlyHigh;
  double? yearlyLow;
  int? timeStamp;

  Instrument({
    this.instrumentId,
    this.instrumentName,
    this.exchangeSegment,
    this.exchange,
    this.expiryDate,
    this.instrumentType,
    this.lotSize,
    this.optionType,
    this.priceBandHigh,
    this.priceBandLow,
    this.strikePrice,
    this.symbol,
    this.tickSize,
    this.freezeQty,
    this.lastPrice,
    this.openPrice,
    this.highPrice,
    this.lowPrice,
    this.closePrice,
    this.yearlyHigh,
    this.yearlyLow,
    this.timeStamp,
  });

  Instrument.fromJson(Map<String, dynamic> json) {
    instrumentId = json['instrumentId'].toString();
    instrumentName = json['instrumentName'].toString();
    exchangeSegment = json['exchangeSegment'].toString();
    exchange = json['exchange'].toString();
    expiryDate = json['expiryDate'].toString();
    instrumentType = json['instrumentType'].toString();
    lotSize = json['lotSize'].toString();
    optionType = json['optionType'].toString();
    priceBandHigh = json['priceBandHigh'].toString();
    priceBandLow = json['priceBandLow'].toString();
    strikePrice = json['strikePrice'].toString();
    symbol = json['symbol'].toString();
    tickSize = json['tickSize'].toString();
    freezeQty = json['freezeQty'].toString();

    // These fields won't come from DB, but useful when updating via WebSocket
    lastPrice = 0;
    openPrice = 0;
    highPrice = 0;
    lowPrice = 0;
    closePrice = 0;
    yearlyHigh = 0;
    yearlyLow = 0;
    timeStamp = 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['instrumentId'] = instrumentId;
    data['instrumentName'] = instrumentName;
    data['exchangeSegment'] = exchangeSegment;
    data['exchange'] = exchange;
    data['expiryDate'] = expiryDate;
    data['instrumentType'] = instrumentType;
    data['lotSize'] = lotSize;
    data['optionType'] = optionType;
    data['priceBandHigh'] = priceBandHigh;
    data['priceBandLow'] = priceBandLow;
    data['strikePrice'] = strikePrice;
    data['symbol'] = symbol;
    data['tickSize'] = tickSize;
    data['freezeQty'] = freezeQty;
    // No need to save dynamic fields in DB JSON
    return data;
  }
}
