class Env {
  // Run with: flutter run --dart-define=API_URL=http://<your-ip>:5000/api
  static const apiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://10.0.2.2:5000/api',
  );
}
