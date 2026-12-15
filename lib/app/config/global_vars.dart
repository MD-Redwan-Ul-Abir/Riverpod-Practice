import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Mutable, app-lifetime global state. Prefer Riverpod providers for feature
/// state; keep this for cross-cutting values (auth token, device info, config).
class Globals {
  Globals._();

  static String authToken = '';
  static String fcmToken = '';
  static String userId = '';
  static String? email;
  static String fullName = '';
  static String? deviceId;
  static String? deviceName;
  static String? language;
  static String? appVersion;
  static String? buildNumber;

  static String baseUrl = '';
  static String dummyImage = '';

  /// Populate config values from the loaded `.env` file. Call after
  /// `dotenv.load(...)` in `main()`.
  static void initializeFromEnv() {
    baseUrl = dotenv.env['BASE_URL'] ?? '';
  }
}
