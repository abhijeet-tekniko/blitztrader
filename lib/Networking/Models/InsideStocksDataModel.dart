class InsideStocksDataModel {
  String? instrumentID;
  String? exchangeSegment;
  String? exchangeInstrumentID;
  String? instrumentName;
  String? timestamp;
  String? lTP;
  String? lTQ;
  String? lTT;
  String? aTP;
  String? vTT;
  String? tBQ;
  String? tSQ;
  String? oI;
  String? open;
  String? high;
  String? low;
  String? close;
  List<BidLevel>? bidLevel;
  List<AskLevel>? askLevel;

  InsideStocksDataModel({
    this.instrumentID,
    this.exchangeSegment,
    this.exchangeInstrumentID,
    this.instrumentName,
    this.timestamp,
    this.lTP,
    this.lTQ,
    this.lTT,
    this.aTP,
    this.vTT,
    this.tBQ,
    this.tSQ,
    this.oI,
    this.open,
    this.high,
    this.low,
    this.close,
    this.bidLevel,
    this.askLevel,
  });

  InsideStocksDataModel.fromJson(Map<String, dynamic> json) {
    instrumentID = json['InstrumentID']?.toString();
    exchangeSegment = json['ExchangeSegment']?.toString();
    exchangeInstrumentID = json['ExchangeInstrumentID']?.toString();
    instrumentName = json['InstrumentName']?.toString();
    timestamp = json['Timestamp']?.toString();
    lTP = json['LTP']?.toString();
    lTQ = json['LTQ']?.toString();
    lTT = json['LTT']?.toString();
    aTP = json['ATP']?.toString();
    vTT = json['VTT']?.toString();
    tBQ = json['TBQ']?.toString();
    tSQ = json['TSQ']?.toString();
    oI = json['OI']?.toString();
    open = json['Open']?.toString();
    high = json['High']?.toString();
    low = json['Low']?.toString();
    close = json['Close']?.toString();

    if (json['BidLevel'] != null) {
      bidLevel = <BidLevel>[];
      json['BidLevel'].forEach((v) {
        bidLevel!.add(BidLevel.fromJson(v));
      });
    }

    if (json['AskLevel'] != null) {
      askLevel = <AskLevel>[];
      json['AskLevel'].forEach((v) {
        askLevel!.add(AskLevel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['InstrumentID'] = instrumentID;
    data['ExchangeSegment'] = exchangeSegment;
    data['ExchangeInstrumentID'] = exchangeInstrumentID;
    data['InstrumentName'] = instrumentName;
    data['Timestamp'] = timestamp;
    data['LTP'] = lTP;
    data['LTQ'] = lTQ;
    data['LTT'] = lTT;
    data['ATP'] = aTP;
    data['VTT'] = vTT;
    data['TBQ'] = tBQ;
    data['TSQ'] = tSQ;
    data['OI'] = oI;
    data['Open'] = open;
    data['High'] = high;
    data['Low'] = low;
    data['Close'] = close;

    if (bidLevel != null) {
      data['BidLevel'] = bidLevel!.map((v) => v.toJson()).toList();
    }
    if (askLevel != null) {
      data['AskLevel'] = askLevel!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class BidLevel {
  String? qty;
  String? price;
  String? orders;

  BidLevel({this.qty, this.price, this.orders});

  BidLevel.fromJson(Map<String, dynamic> json) {
    qty = json['Qty']?.toString();
    price = json['Price']?.toString();
    orders = json['Orders']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      'Qty': qty,
      'Price': price,
      'Orders': orders,
    };
  }
}

class AskLevel {
  String? qty;
  String? price;
  String? orders;

  AskLevel({this.qty, this.price, this.orders});

  AskLevel.fromJson(Map<String, dynamic> json) {
    qty = json['Qty']?.toString();
    price = json['Price']?.toString();
    orders = json['Orders']?.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      'Qty': qty,
      'Price': price,
      'Orders': orders,
    };
  }
}
