import '../../../app/config/global_vars.dart';

/// Central registry of API paths. [baseUrl] comes from [Globals] (loaded from
/// the environment). Replace the samples below with your endpoints.
class ApiEndPoints {
  ApiEndPoints._();

  static String get baseUrl => Globals.baseUrl;

  static const String login = 'auth/login';
  static const String register = 'auth/register';
  static const String profile = 'user/profile';
}
