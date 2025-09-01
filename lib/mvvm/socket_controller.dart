import 'package:get/get.dart';
import '../model/socket_msg_body_model.dart';
import '../model/chat_box_model.dart';
import '../model/socket_msg_resp_model.dart';
import '../repo/socket_repo.dart';
import '../service/socket_service.dart';

class SocketController extends GetxController {
  final SocketRepository _repository = SocketRepository(SocketService());
  final String url = "https://veritas-ai.jeuxvps.com";
  final String token =
      "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6Ijk2NmM1MGM4LTM3OTYtNGYyNC04MjViLTE3NjUxYTAyMWUyMiIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzU2NzA1MzA2LCJleHAiOjE3NTczMTAxMDZ9.Bxh5uhomcmSgzD8tzq7TDmxUNrNEKMmS3-ZWFsrN5L4";
  var connectionStatus = "Disconnected".obs;
  var messages = <SocketMessageRespModel>[].obs;
  var chatBoxes = <ChatBoxModel>[].obs;
  var currentChatBoxId = "".obs;
  var isConnected = false.obs;
  var isAIThinking = false.obs;
  var thinkingMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
    _setupListeners();
  }

  void _setupListeners() {
    _repository.listenMessages((msg) {
      messages.add(msg);
    });

    _repository.listenChatHistory((history) {
      messages.assignAll(history.messages);
    });

    _repository.listenChatTitleUpdated((chatBoxId, title) {
      final index = chatBoxes.indexWhere((box) => box?.id == chatBoxId);
      if (index != -1) {
        chatBoxes[index] = chatBoxes[index].copyWith(title: title);
      }
    });

    _repository.listenNewMessage((msg) {
      messages.add(msg);
    });

    _repository.listenMessageSent((msg) {
      messages.add(msg);
    });

    _repository.listenAIThinking((data) {
      isAIThinking.value = data.isThinking;
      thinkingMessage.value = data.message;
    });

    _repository.listenChatCreated((chatBox) {
      chatBoxes.add(chatBox);
    });

    _repository.listenChatList((chats) {
      chatBoxes.assignAll(chats.chatBoxes);
    });

    _repository.listenChatDeleted((chatBoxId) {
      chatBoxes.removeWhere((box) => box.id == chatBoxId);
      if (currentChatBoxId.value == chatBoxId) {
        currentChatBoxId.value = "";
        messages.clear();
      }
    });

    _repository.listenMessagesMarkedRead((chatBoxId) {
      messages.where((msg) => msg.chatBoxId == chatBoxId && msg.messageType == 'ai').forEach((msg) {
        msg.isRead = true;
      });
      messages.refresh();
    });

    _repository.listenError((error) {
      Get.snackbar("Error", error.message);
    });
  }

  void connect() {
    _repository.connect(url, token, (status) {
      connectionStatus.value = status;
      isConnected.value = _repository.isConnected;
      print("Connection status: $status, isConnected: ${isConnected.value}");
      if (isConnected.value) {
        getChats();
      }
    });
  }

  void disconnect() {
    _repository.disconnect((status) {
      connectionStatus.value = status;
      isConnected.value = _repository.isConnected;
      print("Connection status: $status, isConnected: ${isConnected.value}");
      chatBoxes.clear();
      messages.clear();
      currentChatBoxId.value = "";
    });
  }

  void joinChat(String chatBoxId) {
    if (isConnected.value) {
      currentChatBoxId.value = chatBoxId;
      messages.clear();
      _repository.joinChat(chatBoxId);
      markMessagesRead(chatBoxId);
    }
  }

  void sendMessage(String message) {
    if (isConnected.value && currentChatBoxId.value.isNotEmpty) {
      final request = SocketMessageReqModel(
        chatBoxId: currentChatBoxId.value,
        message: message,
        timestamp: DateTime.now().millisecondsSinceEpoch,
        messageType: 'user',
      );
      _repository.sendMessage(request);
    }
  }

  void createChat(String title) {
    if (isConnected.value) {
      _repository.createChat(title);
    }
  }

  void getChats() {
    if (isConnected.value) {
      _repository.getChats();
    }
  }

  void deleteChat(String chatBoxId) {
    if (isConnected.value) {
      _repository.deleteChat(chatBoxId);
    }
  }

  void markMessagesRead(String chatBoxId) {
    if (isConnected.value) {
      _repository.markMessagesRead(chatBoxId);
    }
  }
}