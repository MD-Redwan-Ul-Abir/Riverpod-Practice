/// Base class for all network/data exceptions.
class AppException implements Exception {
  final String message;
  final String prefix;

  AppException(this.message, this.prefix);

  @override
  String toString() => '$prefix$message';
}

class FetchDataException extends AppException {
  FetchDataException(String message) : super(message, 'Network error: ');
}

class BadRequestException extends AppException {
  BadRequestException(String message) : super(message, 'Invalid request: ');
}

class UnauthorisedException extends AppException {
  UnauthorisedException(String message) : super(message, 'Unauthorised: ');
}

class NotFoundException extends AppException {
  NotFoundException(String message) : super(message, 'Not found: ');
}

class ServerException extends AppException {
  ServerException(String message) : super(message, 'Server error: ');
}

class TimeOutException extends AppException {
  TimeOutException(String message) : super(message, 'Timeout: ');
}
