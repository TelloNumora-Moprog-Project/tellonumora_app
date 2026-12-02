class MessageModel {
  final int? id;
  final String sender;
  final String receiver;
  final String content;
  final DateTime timestamp;

  const MessageModel({this.id, required this.sender, required this.receiver, required this.content, required this.timestamp,});

  factory MessageModel.fromMap(Map<String, Object?> map) {
    return MessageModel(
      id: map['id'] as int?,
      sender: map['sender'] as String,
      receiver: map['receiver'] as String,
      content: map['content'] as String,
      timestamp: DateTime.parse(map['timestamp'] as String),
    );
  }

  String get formattedTime {
    final h = timestamp.hour.toString().padLeft(2, '0');
    final m = timestamp.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}

class ConversationPreview {
  final String peerPhone;
  final String lastMessage;
  final DateTime lastTime;
  final bool SentByMe;

  const ConversationPreview({
    required this.peerPhone,
    required this.lastMessage,
    required this.lastTime,
    required this.SentByMe,
  });

  String get formattedTime {
    final h = lastTime.hour.toString().padLeft(2, '0');
    final m = lastTime.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}