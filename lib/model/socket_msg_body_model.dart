class SocketMessageReqModel {
  final String? chatBoxId;
  final String message;
  final int timestamp;
  final String messageType;

  SocketMessageReqModel({
    this.chatBoxId,
    required this.message,
    required this.timestamp,
    required this.messageType,
  });

  Map<String, dynamic> toJson() => {
    if (chatBoxId != null) "chatBoxId": chatBoxId,
    "message": message,
    "timestamp": timestamp,
    "messageType": messageType,
  };
}