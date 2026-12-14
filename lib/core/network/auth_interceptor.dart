import 'package:dio/dio.dart';
import '../config/api_endpoints.dart';
import '../storage/secure_token_storage.dart';
import 'api_client.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(this.storage, this.onExpired);

  final SecureTokenStorage storage;
  final void Function() onExpired;
  final _plain = Dio(ApiClient.options);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await storage.access;
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final req = err.requestOptions;
    if (err.response?.statusCode != 401 || req.path.startsWith('/auth/')) {
      return handler.next(err);
    }
    try {
      var token = await storage.access;
      // Another request may already have refreshed the token.
      if (req.headers['Authorization'] == 'Bearer $token') {
        final res = await _plain.post(Api.refresh,
            data: {'refreshToken': await storage.refresh});
        token = res.data['accessToken'] as String;
        await storage.save(token, res.data['refreshToken'] as String);
      }
      req.headers['Authorization'] = 'Bearer $token';
      handler.resolve(await _plain.fetch(req));
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await storage.clear();
        onExpired();
      }
      handler.next(e);
    }
  }
}
