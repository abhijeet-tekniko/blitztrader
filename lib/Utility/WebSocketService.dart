import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:blitz_trader/Utility/Utils.dart';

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

      _channel.stream.listen(
            (message) {
          // Utils.log(msg: "WEB_SOCKET  ::  📩 Received: $message");
          onMessageReceived?.call(message);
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
