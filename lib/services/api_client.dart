import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:cookie_jar/cookie_jar.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;

  late Dio dio;

  ApiClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: "http://10.0.2.2:8000",
        contentType: Headers.formUrlEncodedContentType,
        headers: {"Host": "chat.localhost"},
        validateStatus: (_) => true,
      ),
    );

    dio.interceptors.add(CookieManager(CookieJar()));
  }
}
