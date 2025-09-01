import '../model/socket_msg_body_model.dart';
import '../model/chat_box_model.dart';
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

  void joinChat(String chatBoxId) {
    _socketService.emit("join_chat", {"chatBoxId": chatBoxId});
  }

  /// ✅ FIXED: Use ReqModel for emitting messages
  void sendMessage(SocketMessageReqModel request) {
    _socketService.emit("send_message", request.toJson());
  }
  void createChat(String title) {
    _socketService.emit("create_chat", {"title": title});
  }

  void getChats() {
    _socketService.emit("get_chats", {});
  }

  void deleteChat(String chatBoxId) {
    _socketService.emit("delete_chat", {"chatBoxId": chatBoxId});
  }

  void markMessagesRead(String chatBoxId) {
    _socketService.emit("mark_messages_read", {"chatBoxId": chatBoxId});
  }

  void listenMessages(Function(SocketMessageRespModel) onMessage) {
    _socketService.on("message", (data) {
      if (data is Map<String, dynamic>) {
        onMessage(SocketMessageRespModel.fromJson(data));
      }
    });
  }

  void listenChatHistory(Function(ChatHistory) onHistory) {
    _socketService.on("chat_history", (data) {
      if (data is Map<String, dynamic>) {
        onHistory(ChatHistory.fromJson(data));
      }
    });
  }

  void listenChatTitleUpdated(Function(String, String) onUpdate) {
    _socketService.on("chat_title_updated", (data) {
      if (data is Map<String, dynamic>) {
        onUpdate(data["chatBoxId"], data["title"]);
      }
    });
  }

  void listenNewMessage(Function(SocketMessageRespModel) onMessage) {
    _socketService.on("new_message", (data) {
      if (data is Map<String, dynamic>) {
        onMessage(SocketMessageRespModel.fromJson(data));
      }
    });
  }

  void listenMessageSent(Function(SocketMessageRespModel) onMessage) {
    _socketService.on("message_sent", (data) {
      if (data is Map<String, dynamic>) {
        onMessage(SocketMessageRespModel.fromJson(data));
      }
    });
  }

  void listenAIThinking(Function(AIThinkingData) onThinking) {
    _socketService.on("ai_thinking", (data) {
      if (data is Map<String, dynamic>) {
        onThinking(AIThinkingData.fromJson(data));
      }
    });
  }

  void listenChatCreated(Function(ChatBoxModel) onCreated) {
    _socketService.on("chat_created", (data) {
      if (data is Map<String, dynamic>) {
        onCreated(ChatBoxModel.fromJson(data));
      }
    });
  }

  void listenChatList(Function(ChatList) onList) {
    _socketService.on("chat_list", (data) {
      if (data is Map<String, dynamic>) {
        onList(ChatList.fromJson(data));
      }
    });
  }

  void listenChatDeleted(Function(String) onDeleted) {
    _socketService.on("chat_deleted", (data) {
      if (data is Map<String, dynamic>) {
        onDeleted(data["chatBoxId"]);
      }
    });
  }

  void listenMessagesMarkedRead(Function(String) onRead) {
    _socketService.on("messages_marked_read", (data) {
      if (data is Map<String, dynamic>) {
        onRead(data["chatBoxId"]);
      }
    });
  }

  void listenError(Function(ErrorMessage) onError) {
    _socketService.on("error", (data) {
      if (data is Map<String, dynamic>) {
        onError(ErrorMessage.fromJson(data));
      }
    });
  }

  bool get isConnected => _socketService.isConnected;
}