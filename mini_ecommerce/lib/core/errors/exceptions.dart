/// Custom exceptions for the application.
class AppException implements Exception {
  const AppException(this.message, [this.statusCode]);

  final String message;
  final int? statusCode;

  @override
  String toString() => 'AppException: $message';
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'Network error', super.statusCode]);
}

class ServerException extends AppException {
  const ServerException([super.message = 'Server error', super.statusCode]);
}

class CacheException extends AppException {
  const CacheException([super.message = 'Cache error']);
}
