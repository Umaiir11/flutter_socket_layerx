import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  IO.Socket? _socket;

  IO.Socket? get socket => _socket;

  void initConnection({
    required String url,
    required String token,
    required Function(String) onStatus,
  }) {
    try {
      _socket = IO.io(
        url,
        IO.OptionBuilder()
            .setTransports(['websocket'])
            .disableAutoConnect()
            .setTimeout(10000)
            .setReconnectionAttempts(5)
            .setReconnectionDelay(2000)
            .setQuery({"token": token})
            .setExtraHeaders({"Authorization": "Bearer $token"})
            .build(),
      );

      _socket!.onConnect((_) {
        print("Socket connected: ${_socket!.connected}");
        onStatus("Connected");
      });
      _socket!.onDisconnect((_) {
        print("Socket disconnected: ${_socket!.connected}");
        onStatus("Disconnected");
      });
      _socket!.onError((err) => onStatus("Error: $err"));
      _socket!.onConnectError((err) => onStatus("Connection Error: $err"));

      print("Initiating connection...");
      _socket!.connect();
      onStatus("Connecting...");
    } catch (e) {
      onStatus("Exception: $e");
    }
  }

  void disconnect(Function(String) onStatus) {
    try {
      _socket?.disconnect();
      _socket?.dispose();
      _socket = null;
      onStatus("Disconnected");
    } catch (e) {
      onStatus("Error on disconnect: $e");
    }
  }

  void emit(String event, dynamic data) {
    if (_socket != null && _socket!.connected) {
      _socket!.emit(event, data);
    }
  }

  void on(String event, Function(dynamic) callback) {
    _socket?.on(event, callback);
  }

  void off(String event) {
    _socket?.off(event);
  }

  bool get isConnected => _socket?.connected ?? false;
}
