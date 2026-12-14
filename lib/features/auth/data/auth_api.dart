import 'package:dio/dio.dart';
import '../../../core/config/api_endpoints.dart';

class AuthApi {
  AuthApi(this.dio);
  final Dio dio;

  Future<Response> register(Map<String, String> body) =>
      dio.post(Api.register, data: body);
  Future<Response> login(String email, String password) =>
      dio.post(Api.login, data: {'email': email, 'password': password});
  Future<Response> post(String path, Map<String, String> body) =>
      dio.post(path, data: body);
  Future<Response> me() => dio.get(Api.me);
  Future<Response> logout(String? token) =>
      dio.post(Api.logout, data: {'refreshToken': token});
}
