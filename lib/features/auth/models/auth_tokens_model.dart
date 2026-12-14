class AuthTokens {
  AuthTokens.fromJson(Map<String, dynamic> j)
      : access = j['accessToken'] as String,
        refresh = j['refreshToken'] as String;
  final String access;
  final String refresh;
}
