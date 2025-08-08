import 'dart:async';
import 'dart:convert';

import 'package:blitz_trader/Networking/ApiParameters.dart';
import 'package:blitz_trader/Utility/Utils.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

import '../protos/protos/message.pb.dart';

/*
flutter: 🛑 Encoded Message : wh9pihlmUIKRjruU0+UBWAFggol6agpOSUZUWSBCQU5LcMW4mcAGeZqZmZkhAutAgQEAAAAAaM3qQIkBzczMzLQU60CRAWdmZmZesupAmQFnZmZmRoLqQKEBMzMzM2uY6kCpATMzMzO7f+ZACOEL{1010010002000002 [119 104 57 112 105 104 108 109 85 73 75 82 106 114 117 85 48 43 85 66 87 65 70 103 103 111 108 54 97 103 112 79 83 85 90 85 87 83 66 67 81 85 53 76 99 77 87 52 109 99 65 71 101 90 113 90 109 90 107 104 65 117 116 65 103 81 69 65 65 65 65 65 97 77 51 113 81 73 107 66 122 99 122 77 122 76 81 85 54 48 67 82 65 87 100 109 90 109 90 101 115 117 112 65 109 81 70 110 90 109 90 109 82 111 76 113 81 75 69 66 77 122 77 122 77 50 117 89 54 107 67 112 65 84 77 122 77 122 79 55 102 43 90 65 67 79 69 76]}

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
**/


/*ws://182.70.127.254:11022/streaming/ws?key=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJodHRwOi8vc2NoZW1hcy54bWxzb2FwLm9yZy93cy8yMDA1LzA1L2lkZW50aXR5L2NsYWltcy9uYW1laWRlbnRpZmllciI6ImYzMmVlNzhkLTZlY2EtNDMyMC1iMWQ2LWE0MGFlZjFiMzg3YiIsImh0dHA6Ly9zY2hlbWFzLnhtbHNvYXAub3JnL3dzLzIwMDUvMDUvaWRlbnRpdHkvY2xhaW1zL25hbWUiOiJURVNUVVNFUiIsImFwcE5hbWUiOiJibGl0ei1URVNUVVNFUiIsImlwQWRkcmVzcyI6Ijo6ZmZmZjoxNzIuMTguMC4xIiwiaHR0cDovL3NjaGVtYXMubWljcm9zb2Z0LmNvbS93cy8yMDA4LzA2L2lkZW50aXR5L2NsYWltcy9yb2xlIjoiQ2xpZW50IiwiZXhwIjoxNzQ2MTIzMTk3LCJpc3MiOiJRdWFudHhwcmVzcyIsImF1ZCI6IkJsaXR6VXNlciJ9.T-YZZ9lJais0LMqV8b8bBj8kyOJzI8Ra0dLtpzWdSII*/
/* _url = 'ws://103.177.180.141:11022/ws?key=$key';*/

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
      Utils.log(msg: "WEB_SOCKET  ::  ${instrumentIds}");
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




