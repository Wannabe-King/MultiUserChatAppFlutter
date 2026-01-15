import 'api_client.dart';

class ChatService {
  final _api = ApiClient().dio;

  Future<List<dynamic>> getMyChats() async {
    final res = await _api.get(
      "/api/method/chat_app.chat_app.api.chat.get_my_chats",
    );
    return res.data["message"];
  }

  Future<List<dynamic>> getMessages(String chatId, {String? after}) async {
    final res = await _api.get(
      "/api/method/chat_app.chat_app.api.chat.get_chat_messages",
      queryParameters: {"chat_id": chatId, if (after != null) "after": after},
    );
    return res.data["message"];
  }

  Future<void> sendMessage(String chatId, String content) async {
    await _api.post(
      "/api/method/chat_app.chat_app.api.chat.send_message",
      data: {"chat_id": chatId, "content": content},
    );
  }

  Future<String> createChat(String otherUserEmail) async {
    final res = await _api.post(
      "/api/method/chat_app.chat_app.api.chat.create_chat",
      data: {"other_user": otherUserEmail},
    );
    print(res.data);
    return res.data["message"]["chat_id"];
  }
}
