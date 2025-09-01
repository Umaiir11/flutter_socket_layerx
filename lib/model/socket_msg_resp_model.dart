

class SocketMessageRespModel {
  final String? chatBoxId;
  final String? message;
  final String? sender;
  final int? timestamp;
  final String? messageType;
  bool? isRead;

  SocketMessageRespModel({
    this.chatBoxId,
    this.message,
    this.sender,
    this.timestamp,
    this.messageType,
    this.isRead,
  });

  factory SocketMessageRespModel.fromJson(dynamic json) {
    try {
      return SocketMessageRespModel(
        chatBoxId: json["chatBoxId"]?.toString(),
        message: json["message"]?.toString(),
        sender: json["sender"]?.toString(),
        timestamp: json["timestamp"] is int ? json["timestamp"] : null,
        messageType: json["messageType"]?.toString(),
        isRead: json["isRead"] as bool?,
      );
    } catch (_) {
      return SocketMessageRespModel(message: json.toString());
    }
  }

  Map<String, dynamic> toJson() {
    return {
      "chatBoxId": chatBoxId,
      "message": message,
      "sender": sender,
      "timestamp": timestamp,
      "messageType": messageType,
      "isRead": isRead,
    };
  }
}


class ChatBoxModel {
  final String id;
  final String userId;
  final String title;
  final DateTime lastMessageAt;
  final bool isActive;
  final List<SocketMessageRespModel> messages;

  ChatBoxModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.lastMessageAt,
    required this.isActive,
    required this.messages,
  });

  factory ChatBoxModel.fromJson(Map<String, dynamic> json) {
    return ChatBoxModel(
      id: json["id"].toString(),
      userId: json["userId"].toString(),
      title: json["title"].toString(),
      lastMessageAt: DateTime.parse(json["lastMessageAt"]),
      isActive: json["isActive"] as bool,
      messages: (json["messages"] as List<dynamic>?)
          ?.map((msg) => SocketMessageRespModel.fromJson(msg))
          .toList() ??
          [],
    );
  }

  /// ✅ CopyWith method
  ChatBoxModel copyWith({
    String? id,
    String? userId,
    String? title,
    DateTime? lastMessageAt,
    bool? isActive,
    List<SocketMessageRespModel>? messages,
  }) {
    return ChatBoxModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      isActive: isActive ?? this.isActive,
      messages: messages ?? List<SocketMessageRespModel>.from(this.messages),
    );
  }
}

class ChatHistory {
  final List<SocketMessageRespModel> messages;

  ChatHistory({required this.messages});

  factory ChatHistory.fromJson(Map<String, dynamic> json) {
    return ChatHistory(
      messages: (json["messages"] as List<dynamic>)
          .map((msg) => SocketMessageRespModel.fromJson(msg))
          .toList(),
    );
  }
}

class ChatList {
  final List<ChatBoxModel> chatBoxes;

  ChatList({required this.chatBoxes});

  factory ChatList.fromJson(Map<String, dynamic> json) {
    return ChatList(
      chatBoxes: (json["chatBoxes"] as List<dynamic>)
          .map((box) => ChatBoxModel.fromJson(box))
          .toList(),
    );
  }
}

class AIThinkingData {
  final String chatBoxId;
  final String message;
  final bool isThinking;

  AIThinkingData({
    required this.chatBoxId,
    required this.message,
    required this.isThinking,
  });

  factory AIThinkingData.fromJson(Map<String, dynamic> json) {
    return AIThinkingData(
      chatBoxId: json["chatBoxId"].toString(),
      message: json["message"].toString(),
      isThinking: json["isThinking"] as bool,
    );
  }
}

class ErrorMessage {
  final String message;

  ErrorMessage({required this.message});

  factory ErrorMessage.fromJson(Map<String, dynamic> json) {
    return ErrorMessage(message: json["message"].toString());
  }
}