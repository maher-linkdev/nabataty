/// Base exception for data layer
abstract class AppException implements Exception {
  final String message;
  final dynamic originalError;

  const AppException(this.message, {this.originalError});

  @override
  String toString() => message;
}

/// Server/API exceptions
class ServerException extends AppException {
  final int? statusCode;

  const ServerException(super.message, {this.statusCode, super.originalError});
}

/// Network exceptions
class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

/// Cache exceptions
class CacheException extends AppException {
  const CacheException([super.message = 'Cache error']);
}

/// Parsing/serialization exceptions
class ParsingException extends AppException {
  const ParsingException([super.message = 'Failed to parse data']);
}
