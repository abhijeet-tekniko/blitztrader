import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

 import '../../../../FlatBuffer/InstrumentStatisticLog_strategy_fbs_generated.dart';
import '../../../../FlatBuffer/StrategyInstanceAction_strategy_fbs_generated.dart';
import '../../../../FlatBuffer/StrategyStatisticLog_strategy_fbs_generated.dart';
import '../../../../Networking/APIService.dart';
import '../../../../Networking/ApiParameters.dart';
import '../../../../Networking/Models/GetStrategiesStatisticsModel.dart';
import '../../../../Networking/Models/Strategy.dart';
import '../../../../Networking/Models/UserLiveStrategy.dart';
import '../../../../Utility/DataBase/SavedData.dart';
import '../../../../Utility/Utils.dart';
import '../../home/controllers/home_controller.dart';

import 'dart:async';
import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../../protos/protos/message.pb.dart';
class LiveStrategiesController extends GetxController {
  //TODO: Implement LiveStrategiesController

  RxList<UserLiveStrategy> userLiveStrategy = <UserLiveStrategy>[].obs;
  
  
  final count = 0.obs;
  final isLoading = true.obs;
  @override
  void onInit() {
    super.onInit();
    refreshData();
  }

  void refreshData() {
    getUserLiveStrategy();
    setUpTransactionalWebSocket();
    setUpWebSocket();
    

  }

  Map<String, List<Strategy>> parseStrategies(Map<String, dynamic> json) {
    final Map<String, List<Strategy>> result = {};
    final data = json['data'] as Map<String, dynamic>;

    data.forEach((key, value) {
      List<Strategy> strategies = (value as List)
          .map((e) => Strategy.fromJson(e as Map<String, dynamic>))
          .toList();
      result[key] = strategies;
    });

    return result;
  }


/*
  Future<void> getStrategiesPosition() async {
    try {
      final strategyData = await ApiService.getStrategiesPosition();

      if (strategyData != null) {
        Map<String, List<Strategy>> strategies = parseStrategies(strategyData);

        // Loop through each strategy group
        strategies.forEach((strategyName, strategyList) {
          Utils.log(msg: '📊 Strategy Name: $strategyName');

          double value = 0.0;
          double realizedMTM = 0.0;
          double unRealizedMTM = 0.0;

          for (final s in strategyList) {
            realizedMTM +=  (s.realized ?? 0);
            unRealizedMTM += (s.unRealized ?? 0);
          }

          Utils.log(msg: "💰 Total Value for $strategyName: $value");

          // Try to find a matching strategy in userLiveStrategy list
          final index = userLiveStrategy.value.indexWhere((e) => e.name == strategyName);

          if (index != -1) {
            // userLiveStrategy.value[index].price = value.toStringAsFixed(2);
            userLiveStrategy.value[index].realizedMTM = realizedMTM.toStringAsFixed(2);
            userLiveStrategy.value[index].unRealizedMTM = unRealizedMTM.toStringAsFixed(2);

          } else {
            Utils.log(msg: "⚠️ Strategy not found in userLiveStrategy: $strategyName");
          }
        });

        // Refresh observable list after updates
        userLiveStrategy.refresh();
      }
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      if (e is UnauthorizedException) rethrow;
    }
  }
*/

  Future<void> getUserLiveStrategy() async {
    try {
      if(userLiveStrategy.isEmpty) {
        isLoading.value = true;
      }
      final result = await ApiService.getUserLiveStrategy();
      userLiveStrategy.value = result!.data!;
      getStrategiesStatistics();
      isLoading.value = false;

    } catch (e) {
      isLoading.value = false;

      Utils.log(msg: "❌ Error: $e");
      // Only rethrow if it's Unauthorized
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }

  Future<void> getStrategiesStatistics() async {
    try {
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

        // Processing each strategy group
        groupedData.forEach((strategyInstanceName, strategyList) {
          double totalValue = 0.0;

          for (final s in strategyList) {
            totalValue += (double.tryParse(s.unRealized ?? "0") ?? 0) + (double.tryParse(s.realized ?? "0") ?? 0);
          }

          Utils.log(msg: "💰 $strategyInstanceName ➤ ₹${totalValue.toStringAsFixed(2)}");



          // Update in userLiveStrategyStatistics
          final index = userLiveStrategy.value.indexWhere((e) => e.name == strategyInstanceName);
          if (index != -1) {
            userLiveStrategy.value[index].strategiesStatistics = strategyList;
            for (var data in userLiveStrategy.value[index].strategiesStatistics??[]) {
              final realised = getRealizedMTM(
                  buyPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0,
                  sellPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0,
                  buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0,
                  sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0,
                  multipler: userLiveStrategy[index].multipler);
              data.realized = realised.toStringAsFixed(2) ;
              data.MTM = (realised + (double.tryParse(data.unRealized ?? "0.0") ?? 0)).toStringAsFixed(2);
            }
            userLiveStrategy[index].realizedMTM = userLiveStrategy.value[index].strategiesStatistics
                ?.map((e) => double.tryParse(e.realized ?? "0.0") ?? 0.0)
                .fold(0.0, (a, b) => a + b).toStringAsFixed(2);

            userLiveStrategy[index].unRealizedMTM = userLiveStrategy.value[index].strategiesStatistics
                ?.map((e) => double.tryParse(e.unRealized ?? "0.0") ?? 0.0)
                .fold(0.0, (a, b) => a + b).toStringAsFixed(2);
          } else {
            Utils.log(msg: "⚠️ No matching strategy in userLiveStrategyStatistics for: $strategyInstanceName");
          }
        });

      

        WebSocketService().disconnect();
        WebSocketService().connect(
          key: SavedData.getString(key: ApiParameters.token)!,
        );

      

        userLiveStrategy.refresh();
      }
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      if (e is UnauthorizedException) rethrow;
    }
  }

  void setUpWebSocket() {
    WebSocketService().onConnect = () {
       final instrumentIds = userLiveStrategy
          .expand((a) => a.strategiesStatistics ?? []) // flatten all strategies from all strategies
          .map((e) => e.instrumentId)
          .whereType<String>() // remove nulls safely
          .toList();

      WebSocketService().manageInstrumentSubscription(
        subscribe: true,
        instrumentIds: instrumentIds,
      );


    };

    WebSocketService().onDisconnect = () {
      final instrumentIds = userLiveStrategy
          .expand((a) => a.strategiesStatistics ?? []) // flatten all strategies from all strategies
          .map((e) => e.instrumentId)
          .whereType<String>() // remove nulls safely
          .toList();

      WebSocketService().manageInstrumentSubscription(
        subscribe: false,
        instrumentIds: instrumentIds,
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
    for (var strategy in userLiveStrategy) {
      final stats = strategy.strategiesStatistics;

      if (stats == null) continue;

      final index = stats.indexWhere(
            (s) => s.instrumentId == md.instrumentID.toString(),
      );

      if (index != -1) {
        final data = stats[index];

        // Update LTP
        data.prevLTP = data.lastTradedPrice;
        data.lastTradedPrice = md.lTP.toString();

        // Recalculate realized and unrealized MTM
        final realized = getRealizedMTM(
          buyPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0,
          sellPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0,
          buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0,
          sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0,
          multipler: strategy.multipler,

        );

        final unRealized = getUnrealizedMTM(
          netPosition: double.tryParse(data.netPosition ?? "0") ?? 0.0,
          buyValue: double.tryParse(data.tradeBuyValue ?? "0") ?? 0.0,
          longPosition: double.tryParse(data.longPosition ?? "0") ?? 0.0,
          sellValue: double.tryParse(data.tradeSellValue ?? "0") ?? 0.0,
          shortPosition: double.tryParse(data.shortPosition ?? "0") ?? 0.0,
          ltp: md.lTP,
          multipler: strategy.multipler,
        );

        data.realized = realized.toStringAsFixed(2);
        data.unRealized = unRealized.toStringAsFixed(2);
        data.MTM = (realized + unRealized).toStringAsFixed(2);

        // Update strategy level MTMs
        strategy.realizedMTM = stats
            .map((e) => double.tryParse(e.realized ?? "0.0") ?? 0.0)
            .fold(0.0, (a, b) => a + b)
            .toStringAsFixed(2);

        strategy.unRealizedMTM = stats
            .map((e) => double.tryParse(e.unRealized ?? "0.0") ?? 0.0)
            .fold(0.0, (a, b) => a + b)
            .toStringAsFixed(2);

        break; // LTP updated, exit loop
      }
    }

    userLiveStrategy.refresh();
  }



  double getUnrealizedMTM({
    required double netPosition,
    required double buyValue,
    required double longPosition,
    required double sellValue,
    required double shortPosition,
    required double ltp,
    required int? multipler
  }) {
    final double squareOffPrice = ltp;

    if (squareOffPrice == 0 || squareOffPrice.isNaN) return 0;

    final num multiplier = multipler ?? 1;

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
    required int? multipler,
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

    final num multiplier = multipler ?? 1;

    return (totalSquaredOffQuantity * (sellWeightedAvgPrice - buyWeightedAvgPrice)) * multiplier;
  }



  void setUpTransactionalWebSocket() {

    // TransactionalWebSocketService().disconnect();
    TransactionalWebSocketService().connect(
      accessToken:
      SavedData.getString(key: ApiParameters.token)!.trim(),
    );

    TransactionalWebSocketService().onConnect = () {};

    TransactionalWebSocketService().onDisconnect = () {};

    TransactionalWebSocketService().onMessageReceived = (message) {
      final buffer = message;
      // Utils.log(
      //     msg:
      //         "Transactional_WEB_SOCKET  ::  📥 Message : Home Controller $message");

      if (buffer.length < 40) {
        Utils.log(msg: "Invalid message length");
        return;
      }

      final byteData = ByteData.sublistView(buffer);
      final messageCode = byteData.getInt32(0, Endian.little);

      final userIdBytes = buffer.sublist(4, 40);
      final userId = utf8.decode(userIdBytes.where((b) => b != 0).toList());

      final payloadBytes = buffer.sublist(40);

      // ✅ CORRECT: Convert Uint8List to ByteData

      // Utils.log(msg: "📥 MessageCode: $messageCode | UserId: $userId");
      // Utils.log(msg: "📥 payloadBytes: $payloadBytes");

      switch (messageCode) {
        case 10000:
          final obj = StrategyInstanceAction(payloadBytes);
          final index = userLiveStrategy.value.indexWhere((e) => e.strategyInstanceId == obj.instanceId);

          if (index != -1) {
            userLiveStrategy.value[index].isRunning = obj.status;
            userLiveStrategy.refresh();
          }

          Utils.log(msg:'✅ StrategyInstanceAction: $obj');
          break;

        case 10005:
        // final obj = OutputVariableResponse(payloadBytes);
        // Utils.log(msg:'✅ OutputVariableResponse: $obj');
          break;

        case 50000:
        // final obj = StrategyLogResponse(payloadBytes);
        // Utils.log(msg:'✅ StrategyLogResponse: $obj');
          break;

        case 70000:
        // final obj = OrderLogResponse(payloadBytes);
        // Utils.log(msg:'✅ OrderLogResponse: $obj');
          break;

        case 80000:
          final obj = StrategyStatisticLog(payloadBytes);
          Utils.log(msg: '✅ StrategyStatisticLog: $obj');

          final index = userLiveStrategy.indexWhere(
                (e) => e.strategyInstanceId == obj.strategyInstanceId,
          );

          if (index != -1) {
            final realized = obj.realized ?? 0.0;
            final unRealized = obj.unRealized ?? 0.0;
            final totalValue = realized + unRealized;

            userLiveStrategy[index].realizedMTM = realized.toStringAsFixed(2);
            userLiveStrategy[index].unRealizedMTM = unRealized.toStringAsFixed(2);
            // userLiveStrategy[index].price = totalValue.toStringAsFixed(2);

            Utils.log(msg: "📈 Updated strategy ${obj.strategyInstanceName} -> "
                "Realized: ${realized.toStringAsFixed(2)}, "
                "UnRealized: ${unRealized.toStringAsFixed(2)}, "
                "Total: ${totalValue.toStringAsFixed(2)}");
          } else {
            Utils.log(msg: "⚠️ StrategyInstanceId not found in userLiveStrategy: ${obj.strategyInstanceId}");
          }

          userLiveStrategy.refresh();
          break;


        case 10011:
        // final obj = StrategyInstanceStat(payloadBytes);
        // Utils.log(msg:'✅ StrategyInstanceStat: $obj');
          break;

        case 40010:

          break;

        case 90000:
        final obj = InstrumentStatisticLog(payloadBytes);
        Utils.log(msg:'✅ InstrumentStatisticLog: $obj');
          break;

        default:
          Utils.log(msg:"❓ Unknown messageCode: $messageCode");
          break;
      }
    };
  }



  Future<void> toggleStrategy({
    required String strategyName,
    required String action, // either 'start' or 'stop'
  }) async {
    try {
      final result = await ApiService.toggleStrategy(strategyName: strategyName,action:action );
      // userLiveStrategy.value = result!.data!;
    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      // Only rethrow if it's Unauthorized
      if (e is UnauthorizedException) {
        rethrow;
      }
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    // TransactionalWebSocketService().disconnect();
    WebSocketService().disconnect();
  }

  void increment() => count.value++;
  Future<void> goFlatOrderCommand(String? name) async {
    try {

      final trades = await ApiService.goFlatOrderCommand(strategyName: name ?? "");

      ScaffoldMessenger.of(Get.context!).showSnackBar(
        SnackBar(
          content: Text("${trades?.message}",style: TextStyle(fontSize: 16.px,fontWeight: FontWeight.w600),),
          backgroundColor:Colors.green,
        ),
      );

    } catch (e) {
      Utils.log(msg: "❌ Error: $e");
      if (e is UnauthorizedException) rethrow;
    }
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
