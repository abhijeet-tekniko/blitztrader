import 'package:blitz_trader/Networking/Models/GetTradesModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Networking/APIService.dart';
import '../../../../Networking/Models/GetStrategiesStatisticsModel.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/Utils.dart';

import 'dart:async';
import 'dart:convert';

import 'package:blitz_trader/Networking/ApiParameters.dart';
 import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../../protos/protos/message.pb.dart';
import '../../home/controllers/home_controller.dart';



class StrategiesInsideController extends GetxController with GetSingleTickerProviderStateMixin {
  //TODO: Implement StrategiesInsideController
  late TabController tabController;
  RxInt selectedTabIndex = 0.obs;
  final isPositionLoading = true.obs;
  final isExecutedLoading = true.obs;
  final isPendingLoading = true.obs;
  RxInt multipler = 0.obs;
  final strategyName = "".obs;
  RxList<StrategiesStatistics> userLiveStrategyStatistics = <StrategiesStatistics>[].obs;
  RxList<Trades> tradesList = <Trades>[].obs;
  RxList<Trades> openOrders = <Trades>[].obs;


  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 3, vsync: this);
    if (Get.arguments != null && Get.arguments[0] is String) {
     strategyName.value  = Get.arguments[0];
    }
    multipler.value  = Get.arguments[1];

    tabController.addListener(() {
      updateSelectedTabIndex(tabController.index);
    });
    setUpWebSocket();
    getStrategiesStatistics();
    getTrades();
    getOpenOrders();
  }

  Future<void> getStrategiesStatistics() async {
    try {
      isPositionLoading.value = true;
      final strategyData = await ApiService.getStrategiesStatistics();

      if (strategyData != null && strategyData.data != null) {
        // Grouping by strategy name
        Map<String, List<StrategiesStatistics>> groupedData = {};

        for (final item in strategyData.data!) {
          final key = item.strategyInstanceName ?? "Unnamed";

          if (!groupedData.containsKey(key)) {
            groupedData[key] = [];
          }
          if(item.strategyId?.toLowerCase() == CopyTradeID.toLowerCase()) {
            groupedData[key]!.add(item);
          }
        }

        isPositionLoading.value = false;


        // Processing each strategy group
        groupedData.forEach((strategyInstanceName, strategyList) {
          double totalValue = 0.0;

          for (final s in strategyList) {
            totalValue += (double.tryParse(s.unRealized ?? "0") ?? 0) + (double.tryParse(s.realized ?? "0") ?? 0);
          }

          Utils.log(msg: "💰 $strategyInstanceName ➤ ₹${totalValue.toStringAsFixed(2)}");



          // // Update in userLiveStrategyStatistics
          // final index = userLiveStrategyStatistics.value.indexWhere((e) => e.name == strategyInstanceName);
          // if (index != -1) {
          //   userLiveStrategyStatistics.value[index].price = totalValue.toStringAsFixed(2);
          // } else {
          //   Utils.log(msg: "⚠️ No matching strategy in userLiveStrategyStatistics for: $strategyInstanceName");
          // }
        });

        if(groupedData.containsKey(strategyName.value)){
          userLiveStrategyStatistics.value = groupedData[strategyName.value]!;
        }

        WebSocketService().disconnect();
        WebSocketService().connect(
          key: SavedData.getString(key: ApiParameters.token)!,
        );

        for (var data in userLiveStrategyStatistics) {
          final realised = getRealizedMTM(buyPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0, sellPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0,  buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0, sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0);
          data.realized = realised.toStringAsFixed(2) ;
          data.MTM = (realised + (double.tryParse(data.unRealized ?? "0.0") ?? 0)).toStringAsFixed(2);
        }

        userLiveStrategyStatistics.refresh();
      }
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      if (e is UnauthorizedException) rethrow;
    }
  }
  Future<void> getTrades() async {
    try {
      isExecutedLoading.value = true;

      final trades = await ApiService.getTrades();

      tradesList.assignAll(
        (trades?.data ?? []).where(
              (trade) => trade.strategyInstanceName == strategyName.value,
        ),
      );

      tradesList.refresh();
      isExecutedLoading.value = false;


    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      if (e is UnauthorizedException) rethrow;
    }
  }

  Future<void> getOpenOrders() async {
    try {
      isPendingLoading.value = true;

      final trades = await ApiService.getOpenOrders();

      openOrders.assignAll(
        (trades?.data ?? []).where(
              (trade) => trade.strategyInstanceName == strategyName.value,
        ),
      );

      openOrders.refresh();
      isPendingLoading.value = false;


    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      if (e is UnauthorizedException) rethrow;
    }
  }

  void setUpWebSocket() {
    WebSocketService().onConnect = () {
      Utils.log(msg: "marketData.onConnect::");
      WebSocketService().manageInstrumentSubscription(
        subscribe: true,
        instrumentIds: userLiveStrategyStatistics.map((a) => a.instrumentId ?? "").toList(),
      );


    };

    WebSocketService().onDisconnect = () {

        WebSocketService().manageInstrumentSubscription(
          subscribe: false,
          instrumentIds: userLiveStrategyStatistics.map((a) => a.instrumentId ?? "").toList(),
        );
    };

    WebSocketService().onMessageReceived = (message) {
      // Utils.log(msg: "WEB_SOCKET  ::  📥 Message : Home Controller $message");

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

          switch (protoMsg.messageCode) {
            case 1502:
              final md = protoMsg.marketDepthMessage;
              onMarketDepthDataReceived(md); // 👈 Add this line to update UI
              break;

            case 1505:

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

  void onMarketDepthDataReceived(MarketDepthMessage md) {
    int index = userLiveStrategyStatistics.indexWhere(
          (instrument) => instrument.instrumentId == md.instrumentID.toString(),
    );


     if (index != -1) {
      var data = userLiveStrategyStatistics[index];

      data.prevLTP = data.lastTradedPrice;
      data.lastTradedPrice = md.lTP.toString();

      final realised = getRealizedMTM(buyPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0, sellPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0,  buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0, sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0);

      final unRealised =  getUnrealizedMTM(netPosition: double.tryParse(data.netPosition ?? "0") ?? 0.0, buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0, longPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0, sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0, shortPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0, ltp: md.lTP);

      data.realized = realised.toStringAsFixed(2);
      data.unRealized = unRealised.toStringAsFixed(2);


      data.MTM = (realised + unRealised).toStringAsFixed(2);
      userLiveStrategyStatistics.refresh();
    }
  }


  double getUnrealizedMTM({
    required double netPosition,
    required double buyValue,
    required double longPosition,
    required double sellValue,
    required double shortPosition,
    required double ltp
  }) {
    final double squareOffPrice = ltp;

    if (squareOffPrice == 0 || squareOffPrice.isNaN) return 0;

    final num multiplier = multipler.value ?? 1;

    if (netPosition > 0) {
      double buyWeightedAvgPrice = longPosition == 0 ? 0 : buyValue / longPosition;
      if (buyWeightedAvgPrice.isNaN || !buyWeightedAvgPrice.isFinite) {
        buyWeightedAvgPrice = 0;
      }
      return (netPosition.abs() * (squareOffPrice - buyWeightedAvgPrice)) * multiplier;
    } else if (netPosition < 0) {
      double sellWeightedAvgPrice = shortPosition == 0 ? 0 : sellValue / shortPosition;
      if (sellWeightedAvgPrice.isNaN || !sellWeightedAvgPrice.isFinite) {
        sellWeightedAvgPrice = 0;
      }
      return (netPosition.abs() * (sellWeightedAvgPrice - squareOffPrice)) * multiplier;
    }

    return 0;
  }

  double getRealizedMTM({
    required double buyPosition,
    required double sellPosition,
    required double buyValue,
    required double sellValue,
  }) {
    final double totalSquaredOffQuantity = buyPosition < sellPosition ? buyPosition : sellPosition;

    double buyWeightedAvgPrice = buyPosition == 0 ? 0 : buyValue / buyPosition;
    double sellWeightedAvgPrice = sellPosition == 0 ? 0 : sellValue / sellPosition;

    if (buyWeightedAvgPrice.isNaN || !buyWeightedAvgPrice.isFinite) {
      buyWeightedAvgPrice = 0;
    }

    if (sellWeightedAvgPrice.isNaN || !sellWeightedAvgPrice.isFinite) {
      sellWeightedAvgPrice = 0;
    }

    final num multiplier = multipler.value ?? 1;

    return (totalSquaredOffQuantity * (sellWeightedAvgPrice - buyWeightedAvgPrice)) * multiplier;
  }


  void updateSelectedTabIndex(int index) {

    selectedTabIndex.value = index;
    userLiveStrategyStatistics.refresh();

  }
  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    WebSocketService().disconnect();
  }

  void increment() => count.value++;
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
      Utils.log(msg: "WEB_SOCKET  ::  📉 WebSocket closed due to error: $error");
    }

    if (onDisconnect != null) {
      onDisconnect!(); // <-- Call onDisconnect after disconnection
    }

    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_reconnectTimer?.isActive ?? false) return;

    if (_reconnectAttempts >= _maxReconnectAttempts) {
      Utils.log(msg: "WEB_SOCKET  ::  ❗ Max reconnect attempts ($_maxReconnectAttempts) reached. No more retries.");
      return;
    }

    _reconnectAttempts = _reconnectAttempts + 1;

    Utils.log(msg: "WEB_SOCKET  ::  🔁 Attempt $_reconnectAttempts of $_maxReconnectAttempts in 5 seconds...");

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
      Utils.log(msg: "WEB_SOCKET  ::  ⚠️ Cannot ${subscribe ? "subscribe" : "unsubscribe"}. instrumentIds list is empty.");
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
      Utils.log(msg: "WEB_SOCKET  ::  ❌ Failed to ${subscribe ? "subscribe" : "unsubscribe"}: $e");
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
