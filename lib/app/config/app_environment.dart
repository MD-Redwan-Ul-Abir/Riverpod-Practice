enum AppEnvironment { dev, prod }

/// Selects which `.env` file is loaded and exposes environment helpers.
class AppEnvironmentConfig {
  AppEnvironmentConfig._();

  static AppEnvironment _current = AppEnvironment.dev;

  static AppEnvironment get current => _current;

  static void setEnvironment(AppEnvironment env) {
    _current = env;
  }

  static String get envFileName =>
      _current == AppEnvironment.prod ? '.env.prod' : '.env.dev';

  static bool get isProduction => _current == AppEnvironment.prod;

  static bool get isDevelopment => _current == AppEnvironment.dev;

  static String get name =>
      _current == AppEnvironment.prod ? 'production' : 'development';
}
