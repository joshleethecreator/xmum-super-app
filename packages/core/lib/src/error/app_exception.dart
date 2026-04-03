/// Sealed hierarchy of application-level errors.
///
/// All errors surfaced to the UI or feature layers are one of these types,
/// regardless of origin (network, server, parsing, auth).
sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;
}

/// Server returned a well-formed error response with a machine-readable code.
final class ServerException extends AppException {
  const ServerException({
    required this.code,
    required String message,
    this.details,
  }) : super(message);

  final String code;
  final Object? details;
}

/// Network-level failure: no connectivity, timeout, DNS error.
final class NetworkException extends AppException {
  const NetworkException([String message = 'Network unavailable']) : super(message);
}

/// Session has expired or is absent; redirect to login.
final class UnauthorizedException extends AppException {
  const UnauthorizedException([String message = 'Unauthorised']) : super(message);
}

/// Unexpected local failure: JSON parse error, assertion, etc.
final class UnexpectedException extends AppException {
  const UnexpectedException([String message = 'An unexpected error occurred'])
      : super(message);
}
