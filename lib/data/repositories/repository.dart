import '../provider/network/api_endpoints.dart';
import '../provider/network/api_provider.dart';

/// Base class for repositories: holds a shared [APIProvider] instance.
abstract class BaseRepository {
  final APIProvider api = APIProvider();
}

/// Example repository demonstrating the request pattern. Delete or replace.
class AuthRepository extends BaseRepository {
  Future<dynamic> login({
    required String email,
    required String password,
  }) {
    return api.post(
      ApiEndPoints.login,
      auth: false,
      body: {'email': email, 'password': password},
    );
  }

  Future<dynamic> profile() => api.get(ApiEndPoints.profile);
}
