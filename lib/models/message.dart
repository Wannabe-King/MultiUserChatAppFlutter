class Message {
  final String sender;
  final String content;
  final String sentAt;

  Message({required this.sender, required this.content, required this.sentAt});

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      sender: json["sender"],
      content: json["content"],
      sentAt: json["sent_at"],
    );
  }
}
