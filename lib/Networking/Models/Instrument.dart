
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

  Instrument(
      {this.instrumentId,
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
      this.tickSize});

  Instrument.fromJson(Map<String, dynamic> json) {
    instrumentId = json['instrumentId'];
    instrumentName = json['instrumentName'];
    exchangeSegment = json['exchangeSegment'];
    exchange = json['exchange'];
    expiryDate = json['expiryDate'];
    instrumentType = json['instrumentType'];
    lotSize = json['lotSize'];
    optionType = json['optionType'];
    priceBandHigh = json['priceBandHigh'];
    priceBandLow = json['priceBandLow'];
    strikePrice = json['strikePrice'];
    symbol = json['symbol'];
    tickSize = json['tickSize'];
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
    return data;
  }
}
