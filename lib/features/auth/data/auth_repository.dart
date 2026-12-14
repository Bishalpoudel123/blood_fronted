import 'package:dio/dio.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/storage/secure_token_storage.dart';
import '../models/auth_tokens_model.dart';
import '../models/user_model.dart';
import 'auth_api.dart';

class AuthRepository {
  AuthRepository(this.api, this.storage);
  final AuthApi api;
  final SecureTokenStorage storage;

  Future<T> _run<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> register(Map<String, String> body) =>
      _run(() => api.register(body));

  Future<void> send(String path, Map<String, String> body) =>
      _run(() => api.post(path, body));

  Future<UserModel> login(String email, String password) => _run(() async {
    final d = (await api.login(email, password)).data;
    final tokens = AuthTokens.fromJson(d);
    await storage.save(tokens.access, tokens.refresh);
    return UserModel.fromJson(d['user']);
  });

  Future<UserModel?> currentUser() async {
    if (await storage.refresh == null) return null;
    return _run(() async => UserModel.fromJson((await api.me()).data));
  }

  Future<void> logout() async {
    try {
      await api.logout(await storage.refresh);
    } on DioException {
      // Still sign out on this device when offline.
    }
    await storage.clear();
  }
}
