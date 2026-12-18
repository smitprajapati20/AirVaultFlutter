class AppConstants {
  AppConstants._();

  /// Override at run time:
  /// flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8000
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000', // Android emulator -> your computer
  );

  static const Duration timeout = Duration(seconds: 10);
  static const String healthPath = '/api/v1/health';

  static const String settingsBox = 'settings';
  static const String cacheBox = 'cache';
  static const String lastHealthKey = 'lastHealthCheck';
}
