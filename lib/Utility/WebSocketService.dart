import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:blitz_trader/Utility/Utils.dart';

import '../protos/protos/message.pb.dart';


/*

flutter: 🛑 Encoded Message : wh9pihlmUIKRjruU0+UBWAFggol6agpOSUZUWSBCQU5LcMW4mcAGeZqZmZkhAutAgQEAAAAAaM3qQ
                              IkBzczMzLQU60CRAWdmZmZesupAmQFnZmZmRoLqQKEBMzMzM2uY6kCpATMzMzO7f+ZACOEL{10100
                              10002000002 [119 104 57 112 105 104 108 109 85 73 75 82 106 114 117 85 48 43
                              85 66 87 65 70 103 103 111 108 54 97 103 112 79 83 85 90 85 87 83 66 67 81 85
                              53 76 99 77 87 52 109 99 65 71 101 90 113 90 109 90 107 104 65 117 116 65 103
                              81 69 65 65 65 65 65 97 77 51 113 81 73 107 66 122 99 122 77 122 76 81 85 54
                              48 67 82 65 87 100 109 90 109 90 101 115 117 112 65 109 81 70 110 90 109 90
                              109 82 111 76 113 81 75 69 66 77 122 77 122 77 50 117 89 54 107 67 112 65
                              84 77 122 77 122 79 55 102 43 90 65 67 79 69 76]}
flutter: 🛑 Decoding error: FormatException: Invalid character (at character 149)
flutter: ...RoLqQKEBMzMzM2uY6kCpATMzMzO7f+ZACOEL{1010010002000002 [119 104 57 112 10...
flutter:                                        ^
flutter:
flutter: 📊 Message Code → : 1505
flutter:  Index Message : wh9pihlmUIKRjruU0+UBWAFggol6agpOSUZUWSBCQU5LcMW4mcAGeZqZmZkhAutAgQEAAAAAaM3qQIkBzczMzLQU60CRAWdmZmZesupAmQFnZmZmRoLqQKEBMzMzM2uY6kCpATMzMzO7f+ZACOEL
flutter: 📈 Index → InstrumentID: 1010010002000002
flutter: ExchangeSegment: NSECM
flutter: ExchangeInstrumentID: 2000002
flutter: IndexName: NIFTY BANK
flutter: TimeStamp: 1745247301
flutter: Last: 55313.05
flutter: Open: 54891.25
flutter: High: 55461.65
flutter: Low: 54674.950000000004
flutter: Close: 54290.200000000004
flutter: YearlyHigh: 54467.35
flutter: YearlyLow: 46077.85
flutter:

* */
class WebSocketService {
  // Singleton pattern
  static final WebSocketService _instance = WebSocketService._internal();
  factory WebSocketService() => _instance;
  WebSocketService._internal();

  late WebSocketChannel _channel;
  String? _url;
  String? _lastUsedKey;

  Function(String message)? onMessageReceived;

  bool _isConnected = false;
  Timer? _reconnectTimer;
  bool _manuallyDisconnected = false;


  int _reconnectAttempts = 0;
  final int _maxReconnectAttempts = 5;

  void connect({required String key}) {
    if (_isConnected) return;

    _url = 'ws://103.177.180.141:11022/ws?key=$key';
    _lastUsedKey = key;

    try {
      Utils.log(msg: "WEB_SOCKET  ::  🌐 Trying to connect to WebSocket...");
      _channel = WebSocketChannel.connect(Uri.parse(_url!));
      _isConnected = true;
      _manuallyDisconnected = false;
      _reconnectAttempts = 0; // Reset on successful connection

      Utils.log(msg: "WEB_SOCKET  ::  ✅ Connected to $_url");

      _channel.stream.listen((message)
      {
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
          Utils.log(msg: "📊 Message Code → : ${protoMsg.messageCode}");

          switch (protoMsg.messageCode) {
            case 1502:
              final md = protoMsg.marketDepthMessage;
              Utils.log(msg: "📊 MarketDepth → LTP: ${md.lTP}, OI: ${md.oI}");
              break;

            case 1505:
              final indexList = protoMsg.indexDataListMessage.indexDataList;
              Utils.log(msg: "📈 Index Size → ${indexList.length}");
              for (var index in indexList) {
                Utils.log(msg: "Index Message : $message");

                Utils.log(msg: "📈 Index → $index");
               }
              break;

            default:
              Utils.log(msg: "📬 Unknown MessageCode: ${protoMsg.messageCode}");
          }
        } catch (e) {
          Utils.log(msg: "🛑 Encoded Message : $message");
          Utils.log(msg: "🛑 Decoding error: $e");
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
      return;
    }

    if (error != null) {
      Utils.log(msg: "WEB_SOCKET  ::  📉 WebSocket closed due to error: $error");
    }

    _scheduleReconnect();
  }


  void _scheduleReconnect() {
    if (_reconnectTimer?.isActive ?? false) return;

    if (_reconnectAttempts >= _maxReconnectAttempts) {
      Utils.log(msg: "WEB_SOCKET  ::  ❗ Max reconnect attempts ($_maxReconnectAttempts) reached. No more retries.");
      return;
    }

    _reconnectAttempts++;
    Utils.log(msg: "WEB_SOCKET  ::  🔁 Attempt $_reconnectAttempts of $_maxReconnectAttempts in 5 seconds...");    _reconnectTimer = Timer(Duration(seconds: 5), () {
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

  void subscribeToInstruments(List<String> instrumentIds) {
    if (instrumentIds.isEmpty) {
      Utils.log(msg: "WEB_SOCKET  ::  ⚠️ Cannot subscribe. instrumentIds list is empty.");
      return;
    }

    final payload = {
      "action": "subscribe",
      "instrumentIds": instrumentIds,
    };

    try {
      send(jsonEncode(payload));
    } catch (e) {
      Utils.log(msg: "WEB_SOCKET  ::  ❌ Failed to subscribe: $e");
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
