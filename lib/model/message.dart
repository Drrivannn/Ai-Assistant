class Message {
  final String msg;
  final MessageType msgType;
  Message({required this.msg, required this.msgType});

  Map<String, dynamic> toJson() => {'msg': msg, 'msgType': msgType.name};

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    msg: json['msg'],
    msgType: json['msgType'] == 'user' ? MessageType.user : MessageType.bot,
  );
}

enum MessageType { user, bot }
