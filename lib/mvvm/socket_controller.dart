import 'package:get/get.dart';
import '../model/socket_msg_body_model.dart';
import '../repo/socket_repo.dart';
import '../service/socket_service.dart';

class SocketController extends GetxController {
  final SocketRepository _repository = SocketRepository(SocketService());
  final String url = "https://veritas-ai.jeuxvps.com";
  final String token =
      "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6Ijk2NmM1MGM4LTM3OTYtNGYyNC04MjViLTE3NjUxYTAyMWUyMiIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzU2NzA1MzA2LCJleHAiOjE3NTczMTAxMDZ9.Bxh5uhomcmSgzD8tzq7TDmxUNrNEKMmS3-ZWFsrN5L4";
  var connectionStatus = "Disconnected".obs;
  var messages = <String>[].obs;
  var isConnected = false.obs; // Add observable for isConnected

  @override
  void onInit() {
    super.onInit();
    _repository.listenMessages((msg) {
      messages.add("Received: ${msg.msg} (${msg.sender})");
    });
  }

  void connect() {
    _repository.connect(url, token, (status) {
      connectionStatus.value = status;
      isConnected.value = _repository.isConnected; // Update observable
      print("Connection status: $status, isConnected: ${isConnected.value}");
    });
  }

  void disconnect() {
    _repository.disconnect((status) {
      connectionStatus.value = status;
      isConnected.value = _repository.isConnected; // Update observable
      print("Connection status: $status, isConnected: ${isConnected.value}");
    });
  }

  void sendMessage() {
    if (isConnected.value) { // Use observable
      final request = SocketMessageReqModel(
          msg: "Hello from Flutter",
          timestamp: DateTime.now().millisecondsSinceEpoch);
      _repository.sendMessage(request);
      messages.add("Sent: ${request.msg}");
    }
  }
}