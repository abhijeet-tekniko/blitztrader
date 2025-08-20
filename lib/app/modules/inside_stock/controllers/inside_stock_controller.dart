import 'dart:async';
import 'dart:convert';

import 'package:blitz_trader/Networking/ApiParameters.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_core/src/theme/slider_theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/GetStatisticsModel.dart';
import '../../../../Networking/Models/InsideStocksDataModel.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/Utils.dart';
import '../../../../protos/protos/message.pb.dart';
import '../../../routes/app_pages.dart';

class ChartData {
  final DateTime x;
  final double y;

  ChartData(this.x, this.y);
}

class CustomSfThumbShape extends SfThumbShape {
  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required RenderBox parentBox,
    required RenderBox? child,
    required SfSliderThemeData themeData,
    SfRangeValues? currentValues,
    dynamic currentValue,
    required Paint? paint,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required SfThumb? thumb,
  }) {
    final Canvas canvas = context.canvas;

    // Offset to move thumb below the bar
    final Offset newCenter = Offset(center.dx, center.dy + 9);

    if (thumb == SfThumb.start) {
      // Open → Circle shape
      final Paint circlePaint = Paint()
        ..color = Colors.grey
        ..style = PaintingStyle.fill;
      canvas.drawCircle(newCenter, 4, circlePaint);
    } else if (thumb == SfThumb.end) {
      // LTP → Square shape
      final Rect rect = Rect.fromCenter(center: newCenter, width: 7, height: 7);
      final Paint boxPaint = Paint()
        ..color = Colors.grey
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
      canvas.drawRect(rect, boxPaint);
    }
  }
}

class InsideStockController extends GetxController {
  //TODO: Implement InsideStockController
  final isLoading = false.obs;
  final instrumentId = "".obs;
  final instrumentName = "".obs;
  final exchange = "".obs;
  final instrumentType = "".obs;
  final exchangeSegment = "".obs;
  final lotSize = "".obs;
  final priceBandHigh = "".obs;
  final priceBandLow = "".obs;
  final tickSize = "".obs;
  final freezeQty = "".obs;
  RxList<ChartData> chartData = <ChartData>[].obs;
  final RxDouble minValue = 0.0.obs;
  final RxDouble maxValue = 0.0.obs;
  final Rx<SfRangeValues> values = SfRangeValues(0.0, 0.0).obs;

  final RxDouble difference = 0.0.obs;
  final Rx<Color> differenceColor = Colors.green.obs;
  final RxString formattedDiff = '0.00'.obs;
  final selectedRange = "1m".obs;
  final List<String> ranges = ["1D", "1W", "1M", "6M", "1Y"];


  void updateRange({
    double openPrice = 8,
    double ltp = 1,
    double min = 0,
    double max = 10,
  }) {
    // Set range bounds
    minValue.value = min;
    maxValue.value = max;

    // Set openPrice and ltp as the selected range
    values.value = SfRangeValues(openPrice, ltp);

    // Price difference logic
    final diff = ltp - openPrice;
    difference.value = diff;
    differenceColor.value = diff >= 0 ? Colors.green : Colors.red;
    formattedDiff.value = diff.toStringAsFixed(2);
  }

  final count = 0.obs;
  final Rxn<InsideStocksDataModel> stockData = Rxn<InsideStocksDataModel>();
  final Rxn<Statistics> statistics = Rxn<Statistics>();

  void updateChartDataFromApi(List<dynamic> responseData) {
    final List<ChartData> parsedData = responseData.map((entry) {
      final date = DateTime.parse(entry[0]);
      final closePrice = double.tryParse(entry[4].toString()) ?? 0.0;
      return ChartData(date, closePrice);
    }).toList();

    chartData.value = parsedData;
  }


  Future<void> getMarketFeedHistorical({String duration = "default"}) async {
    try {
      final DateTime now = DateTime.now();

      // Decide fromDate based on duration
      DateTime fromDate;
      String interval;

      switch (duration) {
        case "1D":
          fromDate = now;
          interval = "15m"; // 15 minutes
          break;

        case "1W":
          fromDate = now.subtract(Duration(days: 7));
          interval = "1h"; // 1 hour
          break;

        case "1M":
          fromDate = now.subtract(Duration(days: 30));
          interval = "1d";
          break;

        case "6M":
          fromDate = now.subtract(Duration(days: 180));
          interval = "1d";
          break;

        case "1Y":
          fromDate = now.subtract(Duration(days: 365));
          interval = "1d";
          break;

        default:
          fromDate = now;
          interval = "1m";
      }


      String formattedFromDate =
          "${fromDate.year.toString().padLeft(4, '0')}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
      String formattedToDate =
          "${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

      final Map<String, dynamic> payload = {
        "InstrumentId": int.tryParse(instrumentId.value),
        "exchangeSegment": exchangeSegment.value,
        "fromDate": formattedFromDate,
        "toDate": formattedToDate,
        "interval": interval
      };

      final result =
      await ApiService.getMarketFeedHistorical(bodyParams: payload);

      final List<dynamic> dataMap = List<dynamic>.from(result?.data['data']);
      updateChartDataFromApi(dataMap);

    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
    }
  }


  Timer? _marketFeedTimer;

  void startMarketFeedTimer() {
    _marketFeedTimer?.cancel(); // cancel existing timer if any
    getMarketFeedHistorical();

    _marketFeedTimer = Timer.periodic(Duration(minutes: 1), (timer) {
      getMarketFeedHistorical(duration : selectedRange.value);
    });
  }

  void stopMarketFeedTimer() {
    _marketFeedTimer?.cancel();
  }

  @override
  void onInit() {
    super.onInit();
    updateRange();
    // Ensure Get.arguments contains expected values
    if (Get.arguments == null ||
        Get.arguments is! List ||
        Get.arguments.length < 9) {
      Utils.showToast("Invalid request. Please try again.");
      return;
    }

    final List args = Get.arguments;
    instrumentId.value = args[0];
    instrumentName.value = args[1];
    exchange.value = args[2];
    instrumentType.value = args[3];
    exchangeSegment.value = args[4];
    lotSize.value = args[5];
    priceBandHigh.value = args[6];
    priceBandLow.value = args[7];
    tickSize.value = args[8];
    freezeQty.value = args[9];

    getMarketFeedQuote();
    startMarketFeedTimer();
    getStatistics();

    WebSocketService().onConnect = () {
      WebSocketService().manageInstrumentSubscription(
        subscribe: true,
        instrumentIds: [instrumentId.value],
      );
    };

    WebSocketService().onDisconnect = () {
      WebSocketService().manageInstrumentSubscription(
        subscribe: false,
        instrumentIds: [instrumentId.value],
      );
    };

    WebSocketService().onMessageReceived = (message) {
       try {
        // 1. Clean the message if it has invalid characters
        String cleaned = message;
        final index = message.indexOf('{');
        if (index != -1) {
          cleaned = message.substring(0, index);
        }
        // 2. Decode base64
        final bytes = base64Decode(cleaned);

        // 3. Parse with protobuf
        final protoMsg = MarketDataMessageBase.fromBuffer(bytes);
        // Utils.log(msg: "📊 Message Code → : ${protoMsg.messageCode}");

        switch (protoMsg.messageCode) {
          case 1502:
            final md = protoMsg.marketDepthMessage;
            // Utils.log(msg: "📊 MarketDepth → ${md}");
            // Utils.log(msg: "📊 MarketDepth → LTP: ${md.lTP}, OI: ${md.oI}");
            onMarketDepthDataReceived(md); // 👈 Add this line to update UI
            break;

          default:
            Utils.log(msg: "📬 Unknown MessageCode: ${protoMsg.messageCode}");
        }
      } catch (e) {
        Utils.log(msg: "🛑 Encoded Message : $message");
        Utils.log(msg: "🛑 Decoding error: $e");
      }
    };
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    WebSocketService().disconnect();
    stopMarketFeedTimer();
  }

  void increment() => count.value++;

  Future<void> getMarketFeedQuote() async {
    try {
      isLoading.value = true;

      final result = await ApiService.getMarketFeedQuote(
          instrumentIds: [instrumentId.value]);

      final Map<String, dynamic> dataMap =
          Map<String, dynamic>.from(result?.data['data']);

      updateInstrumentsFromApiData(dataMap);

      WebSocketService().disconnect();
      WebSocketService().connect(
        key: SavedData.getString(key: ApiParameters.token)!,
      );

      isLoading.value = false;
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      isLoading.value = false;
    }
  }

  Future<void> getStatistics() async {
    try {
      final result = await ApiService.getStatistics();
      final filteredList = result?.data
          ?.where((element) =>
              element.instrumentId.toString() == instrumentId.value)
          .toList();

      statistics.value = filteredList?.first;
    } catch (e) {
      Utils.log(msg: "❌ Error getStatistics : $e");
    }
  }

  void updateInstrumentsFromApiData(Map<String, dynamic> instrumentsMap) {
    MapEntry<String, dynamic>? instrument;

    for (final entry in instrumentsMap.entries) {
      if (entry.value['InstrumentID']?.toString() == instrumentId.value) {
        instrument = entry;
        break;
      }
    }

    if (instrument != null) {
      final updatedModel = InsideStocksDataModel.fromJson(instrument.value);
      stockData.value = updatedModel;

      updateRange(
          openPrice: double.tryParse(stockData.value?.open ?? "0.0") ?? 0.0,
          ltp: double.tryParse(stockData.value?.lTP ?? '0.0') ?? 0,
          min: double.tryParse(stockData.value?.low ?? "0.0") ?? 0.0,
          max: double.tryParse(stockData.value?.high ?? "0.0") ?? 0.0);

      Utils.log(msg: "🎯 InsideStocksDataModel updated: $updatedModel");
    } else {
      Utils.log(msg: "⚠️ Instrument ID not found in response");
    }
  }

  void onMarketDepthDataReceived(MarketDepthMessage md) {
    final updatedModel = InsideStocksDataModel(
      instrumentID: md.instrumentID.toString(),
      exchangeSegment: md.exchangeSegment.toString(),
      exchangeInstrumentID: md.exchangeInstrumentID.toString(),
      lTP: md.lTP.toString(),
      lTQ: md.lTQ.toString(),
      lTT: md.lTT.toString(),
      aTP: md.aTP.toString(),
      vTT: md.vTT.toString(),
      oI: md.oI.toString(),
      open: md.open.toString(),
      high: md.high.toString(),
      low: md.low.toString(),
      close: md.close.toString(),
      bidLevel: md.bestBidLevel
          .map((e) => BidLevel(
                qty: e.qty.toString(),
                price: e.price.toString(),
                orders: e.orders.toString(),
              ))
          .toList(),
      askLevel: md.bestAskLevel
          .map((e) => AskLevel(
                qty: e.qty.toString(),
                price: e.price.toString(),
                orders: e.orders.toString(),
              ))
          .toList(),
    );

    stockData.value = updatedModel;
    updateRange(
        openPrice: double.tryParse(stockData.value?.open ?? "0.0") ?? 0.0,
        ltp: double.tryParse(stockData.value?.lTP ?? '0.0') ?? 0,
        min: double.tryParse(stockData.value?.low ?? "0.0") ?? 0.0,
        max: double.tryParse(stockData.value?.high ?? "0.0") ?? 0.0);
  }

  void onBuySellClick({required bool isBuy}) {
     Get.toNamed(Routes.BUY_SELL, arguments: [
       instrumentId.value,
       instrumentName.value,
       exchange.value,
       instrumentType.value,
       exchangeSegment.value,
       lotSize.value,
       priceBandHigh.value,
       priceBandLow.value,
       tickSize.value,
       freezeQty.value,
       stockData.value,
       isBuy
     ]);
  }
}

class WebSocketService {
  // Singleton pattern
  static final WebSocketService _instance = WebSocketService._internal();

  factory WebSocketService() => _instance;

  WebSocketService._internal();

  late WebSocketChannel _channel;
  String? _url;
  String? _lastUsedKey;
  bool _isConnected = false;
  Timer? _reconnectTimer;
  bool _manuallyDisconnected = false;
  int _reconnectAttempts = 0;
  final int _maxReconnectAttempts = 5;

  Function(String message)? onMessageReceived;
  Function(String message)? onMessageReceivedBuySell;
  Function()? onConnect;
  Function()? onDisconnect; // <-- ADD THIS

  void connect({required String key}) {
    if (_isConnected) return;
    // _url = 'ws://103.177.180.141:11022/ws?key=$key';
    _url = '${UriConstant.webSocketUrl}?key=$key';
    _lastUsedKey = key;

    try {
      Utils.log(msg: "WEB_SOCKET  ::  🌐 Trying to connect to WebSocket...");
      _channel = WebSocketChannel.connect(Uri.parse(_url!));
      _isConnected = true;
      _manuallyDisconnected = false;
      _reconnectAttempts = 0; // Reset on successful connection

      Utils.log(msg: "WEB_SOCKET  ::  ✅ Connected to $_url");

      if (onConnect != null) {
        onConnect!();
      }
      _channel.stream.listen(
        (message) {
          if (onMessageReceived != null) {
            onMessageReceived!(message);
          }
          if (onMessageReceivedBuySell != null) {
            onMessageReceivedBuySell!(message);
          }
        },
        onError: (error) {
          Utils.log(msg: "WEB_SOCKET  ::  ❌ WebSocket Error: $error");
          _handleDisconnection(error: error);
        },
        onDone: () {
          Utils.log(msg: "WEB_SOCKET  ::  🔌 WebSocket Disconnected (done)");
          _handleDisconnection();
        },
        cancelOnError: true,
      );
    } catch (e) {
      Utils.log(msg: "WEB_SOCKET  ::  🚫 Connection Exception: $e");
      _handleDisconnection(error: e);
    }
  }

  void _handleDisconnection({dynamic error}) {
    if (!_isConnected) return;
    _isConnected = false;

    if (_manuallyDisconnected) {
      Utils.log(msg: "WEB_SOCKET  ::  🛑 Disconnection was manual.");
      if (onDisconnect != null) {
        onDisconnect!(); // <-- Call onDisconnect even if manual
      }
      return;
    }

    if (error != null) {
      Utils.log(
          msg: "WEB_SOCKET  ::  📉 WebSocket closed due to error: $error");
    }

    if (onDisconnect != null) {
      onDisconnect!(); // <-- Call onDisconnect after disconnection
    }

    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_reconnectTimer?.isActive ?? false) return;

    if (_reconnectAttempts >= _maxReconnectAttempts) {
      Utils.log(
          msg:
              "WEB_SOCKET  ::  ❗ Max reconnect attempts ($_maxReconnectAttempts) reached. No more retries.");
      return;
    }

    _reconnectAttempts = _reconnectAttempts + 1;

    Utils.log(
        msg:
            "WEB_SOCKET  ::  🔁 Attempt $_reconnectAttempts of $_maxReconnectAttempts in 5 seconds...");

    _reconnectTimer = Timer(Duration(seconds: 5), () {
      if (_lastUsedKey != null && !_manuallyDisconnected) {
        connect(key: _lastUsedKey!);
      }
    });
  }

  void send(String message) {
    if (_isConnected) {
      try {
        _channel.sink.add(message);
        Utils.log(msg: "WEB_SOCKET  ::  ➡️ Sending: $message");
      } catch (e) {
        Utils.log(msg: "WEB_SOCKET  ::  ❌ Send failed: $e");
      }
    } else {
      Utils.log(msg: "WEB_SOCKET  ::  ⚠️ Not connected. Message not sent.");
    }
  }

  void manageInstrumentSubscription({
    required List<String> instrumentIds,
    required bool subscribe,
  }) {
    if (instrumentIds.isEmpty) {
      Utils.log(
          msg:
              "WEB_SOCKET  ::  ⚠️ Cannot ${subscribe ? "subscribe" : "unsubscribe"}. instrumentIds list is empty.");
      return;
    }

    List<int> instrumentIdInts =
        instrumentIds.map((id) => int.tryParse(id) ?? 0).toList();

    final payload = {
      "action": subscribe ? "subscribe" : "unsubscribe",
      "instrumentIds": instrumentIdInts,
    };

    try {
      send(jsonEncode(payload));
    } catch (e) {
      Utils.log(
          msg:
              "WEB_SOCKET  ::  ❌ Failed to ${subscribe ? "subscribe" : "unsubscribe"}: $e");
    }
  }

  void disconnect() {
    _manuallyDisconnected = true;
    _reconnectAttempts = 0; // Reset on manual disconnect

    if (_isConnected) {
      try {
        _channel.sink.close(status.goingAway);
        Utils.log(msg: "WEB_SOCKET  ::  👋 Disconnected manually.");
      } catch (e) {
        Utils.log(msg: "WEB_SOCKET  ::  ❌ Manual disconnect error: $e");
      } finally {
        _isConnected = false;
      }
    }

    _reconnectTimer?.cancel();
  }

  bool get isConnected => _isConnected;
}
