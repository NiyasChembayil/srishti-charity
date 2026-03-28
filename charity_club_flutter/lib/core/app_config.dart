class AppConfig {
  /// Backend API root (no trailing slash). Handled via dart-define for production.
  static const String baseUrl = const String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://127.0.0.1:8000/api',
  );

  // For production build, use:
  // flutter build web --dart-define=API_URL=https://your-backend-url.onrender.com/api
}
