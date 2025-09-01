import '../model/socket_msg_body_model.dart';
import '../model/socket_msg_resp_model.dart';
import '../service/socket_service.dart';

class SocketRepository {
  final SocketService _socketService;

  SocketRepository(this._socketService);

  void connect(String url, String token, Function(String) onStatus) {
    _socketService.initConnection(url: url, token: token, onStatus: onStatus);
  }

  void disconnect(Function(String) onStatus) {
    _socketService.disconnect(onStatus);
  }

  void sendMessage(SocketMessageReqModel request) {
    _socketService.emit("message", request.toJson());
  }

  void listenMessages(Function(SocketMessageRespModel) onMessage) {
    _socketService.on("message", (data) {
      if (data is Map<String, dynamic>) {
        onMessage(SocketMessageRespModel.fromJson(data));
      }
    });
  }

  bool get isConnected => _socketService.isConnected;
}
