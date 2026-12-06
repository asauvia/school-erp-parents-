class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => 'AppException: $message (code: $code)';
}

class ServerException extends AppException {
  ServerException([String message = 'Server error occurred', String? code])
      : super(message, code);
}

class CacheException extends AppException {
  CacheException([String message = 'Cache error occurred', String? code])
      : super(message, code);
}

class NetworkException extends AppException {
  NetworkException([String message = 'No Internet connection', String? code])
      : super(message, code);
}

class AuthenticationException extends AppException {
  AuthenticationException([String message = 'Authentication failed', String? code])
      : super(message, code);
}

class ValidationException extends AppException {
  ValidationException([String message = 'Invalid inputs', String? code])
      : super(message, code);
}
