class SocketMessageReqModel {
  final String msg;
  final int timestamp;

  SocketMessageReqModel({
    required this.msg,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    "msg": msg,
    "timestamp": timestamp,
  };
}
