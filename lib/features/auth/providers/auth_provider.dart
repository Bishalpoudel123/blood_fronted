import 'package:flutter/foundation.dart';
import '../data/auth_repository.dart';
import '../models/user_model.dart';

enum AuthStatus { unknown, signedOut, signedIn }

class AuthProvider extends ChangeNotifier {
  AuthProvider(this.repo);
  final AuthRepository repo;
  AuthStatus status = AuthStatus.unknown;
  UserModel? user;

  void _set(UserModel? u) {
    user = u;
    status = u == null ? AuthStatus.signedOut : AuthStatus.signedIn;
    notifyListeners();
  }

  Future<void> restoreSession() async {
    try {
      _set(await repo.currentUser());
    } catch (_) {
      _set(null);
    }
  }

  Future<void> login(String email, String password) async =>
      _set(await repo.login(email, password));
  Future<void> register(Map<String, String> body) => repo.register(body);
  Future<void> send(String path, Map<String, String> body) =>
      repo.send(path, body);
  Future<void> logout() async {
    await repo.logout();
    _set(null);
  }

  void expireSession() => _set(null);
}
