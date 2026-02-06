/// Base failure class for domain-level errors
abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  String toString() => 'Failure: $message';
}

/// Server/API errors
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure(
    super.message, {
    super.code,
    this.statusCode,
  });

  factory ServerFailure.fromStatusCode(int statusCode, [String? message]) {
    switch (statusCode) {
      case 400:
        return ServerFailure(message ?? 'Bad request', statusCode: 400);
      case 401:
        return ServerFailure(message ?? 'Unauthorized',
            statusCode: 401, code: 'UNAUTHORIZED');
      case 403:
        return ServerFailure(message ?? 'Forbidden',
            statusCode: 403, code: 'FORBIDDEN');
      case 404:
        return ServerFailure(message ?? 'Not found',
            statusCode: 404, code: 'NOT_FOUND');
      case 500:
        return ServerFailure(message ?? 'Internal server error',
            statusCode: 500);
      default:
        return ServerFailure(message ?? 'Server error',
            statusCode: statusCode);
    }
  }
}

/// Network connectivity errors
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection'])
      : super(code: 'NETWORK_ERROR');
}

/// Local cache/database errors
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache error'])
      : super(code: 'CACHE_ERROR');
}

/// Validation errors
class ValidationFailure extends Failure {
  final Map<String, String> fieldErrors;

  const ValidationFailure(
    super.message, {
    this.fieldErrors = const {},
  }) : super(code: 'VALIDATION_ERROR');
}

/// Authentication errors
class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Authentication failed'])
      : super(code: 'AUTH_ERROR');
}

/// Permission/authorization errors
class PermissionFailure extends Failure {
  const PermissionFailure([super.message = 'Permission denied'])
      : super(code: 'PERMISSION_DENIED');
}

/// Resource not found
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Resource not found'])
      : super(code: 'NOT_FOUND');
}

/// Unknown/unexpected errors
class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong'])
      : super(code: 'UNKNOWN');
}
