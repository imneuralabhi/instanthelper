class AppException implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  const AppException(this.message, {this.code, this.statusCode});

  @override
  String toString() => 'AppException: $message (code: $code, status: $statusCode)';
}

class ServerException extends AppException {
  const ServerException(super.message, {super.code, super.statusCode});
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

class AuthException extends AppException {
  const AuthException([super.message = 'Authentication failed']);
}

class ValidationException extends AppException {
  const ValidationException(super.message);
}

class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Resource not found']);
}

class TimeoutException extends AppException {
  const TimeoutException([super.message = 'Request timed out']);
}
