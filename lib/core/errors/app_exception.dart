/// Base Exception
abstract class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => message;
}

/// Network Exception
class NetworkException extends AppException {
  NetworkException([String message = "No internet connection"])
    : super(message);
}

/// Server Exception
class ServerException extends AppException {
  ServerException([String message = "Server error occurred"]) : super(message);
}

/// Authentication Exception
class AuthenticationException extends AppException {
  AuthenticationException([String message = "Authentication failed"])
    : super(message);
}

/// Authorization Exception
class AuthorizationException extends AppException {
  AuthorizationException([String message = "Access denied"]) : super(message);
}

/// Flight Not Found
class FlightNotFoundException extends AppException {
  FlightNotFoundException([String message = "Flight could not be found"])
    : super(message);
}

/// Booking Exception
class BookingException extends AppException {
  BookingException([String message = "Booking could not be completed"])
    : super(message);
}

/// Validation Exception
class ValidationException extends AppException {
  ValidationException(String message) : super(message);
}

/// Timeout Exception
class RequestTimeoutException extends AppException {
  RequestTimeoutException([String message = "Request timed out"])
    : super(message);
}

/// Unknown Exception
class UnknownException extends AppException {
  UnknownException([String message = "Something went wrong"]) : super(message);
}
