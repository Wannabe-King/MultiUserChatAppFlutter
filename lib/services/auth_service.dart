import 'api_client.dart';

class AuthService {
  final _api = ApiClient().dio;

  Future<bool> login(String email, String password) async {
    final res = await _api.post(
      "/api/method/login",
      data: {"usr": email, "pwd": password},
    );
    print(res);
    return res.statusCode == 200;
  }

  Future<Map<String, dynamic>> getMe() async {
    final res = await _api.get("/api/method/chat_app.chat_app.api.auth.get_me");
    return res.data["message"];
  }

  Future<void> signup(String email, String password, String name) async {
    await _api.post(
      "api/method/chat_app.chat_app.api.auth.signup",
      data: {"email": email, "password": password, "full_name": name},
    );
  }

  Future<void> logout() async {
    await _api.post("/api/method/logout");
  }
}
