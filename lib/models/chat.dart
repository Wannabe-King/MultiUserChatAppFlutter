class Chat {
  final String id;
  final String? name;

  Chat({required this.id, this.name});

  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(id: json["name"], name: json["chat_name"]);
  }
}
