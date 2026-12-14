import 'package:blood_donation/features/donor_search/providers/donor_search_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'core/network/api_client.dart';
import 'core/network/socket_client.dart';
import 'core/services/notification_service.dart';
import 'core/storage/secure_token_storage.dart';
import 'features/auth/data/auth_api.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/donor/data/donor_api.dart';
import 'features/donor_search/data/donor_search_api.dart';
import 'features/donor_search/data/donor_search_repository.dart';
import 'features/donor_search/providers/donor_search_provider.dart';
import 'features/donation_request/data/donation_request_api.dart';
import 'features/donation_request/data/donation_request_repository.dart';
import 'features/donation_request/providers/donation_request_provider.dart';
import 'features/donor/data/donor_repository.dart';
import 'features/donor/providers/donor_provider.dart';
import 'features/blood_request/data/blood_request_api.dart';
import 'features/blood_request/data/blood_request_repository.dart';
import 'features/blood_request/providers/blood_request_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = SecureTokenStorage();
  final client = ApiClient(storage);
  final auth = AuthProvider(AuthRepository(AuthApi(client.dio), storage));
  client.onSessionExpired = auth.expireSession;
  final socket = SocketClient(storage, NotificationService.show);
  auth.addListener(() => auth.status == AuthStatus.signedIn
      ? socket.connect()
      : socket.disconnect());
  auth.restoreSession();
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider.value(value: auth),
    ChangeNotifierProvider(
        create: (_) => DonorProvider(DonorRepository(DonorApi(client.dio)))),
    ChangeNotifierProvider(
        create: (_) => BloodRequestProvider(
            BloodRequestRepository(BloodRequestApi(client.dio)))),
    ChangeNotifierProvider(
        create: (_) => DonorSearchProvider(
            DonorSearchRepository(DonorSearchApi(client.dio)))),
    ChangeNotifierProvider(
        create: (_) => DonationRequestProvider(
            DonationRequestRepository(DonationRequestApi(client.dio)))),
  ], child: const BloodApp()));
}
