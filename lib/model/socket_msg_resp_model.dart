class SocketMessageRespModel {
  final String? msg;
  final String? sender;

  final int? timestamp;

  SocketMessageRespModel({
    this.msg,
    this.sender,
    this.timestamp,
  });

  factory SocketMessageRespModel.fromJson(dynamic json) {
    try {
      return SocketMessageRespModel(
        msg: json["msg"]?.toString(),
        sender: json["sender"]?.toString(),
        timestamp: json["timestamp"] is int ? json["timestamp"] : null,
      );
    } catch (_) {
      return SocketMessageRespModel(msg: json.toString());
    }
  }

  Map<String, dynamic> toJson() {
    return {
      "msg": msg,
      "sender": sender,
      "timestamp": timestamp,
    };
  }
}
