
import '../../features/auth/providers/auth_provider.dart';

String? guard(AuthStatus status, String path) {
  const public = ['/welcome', '/login', '/signup'];
  switch (status) {
    case AuthStatus.unknown:
      return path == '/' ? null : '/';
    case AuthStatus.signedOut:
      return public.contains(path) ? null : '/welcome';
    case AuthStatus.signedIn:
      return path == '/' || public.contains(path) ? '/home' : null;
  }
}
