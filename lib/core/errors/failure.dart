class Failure {
  final String message;

  Failure(this.message);
}

class NetworkFailure extends Failure {
  NetworkFailure([super.message = "No internet connection"]);
}

class ServerFailure extends Failure {
  ServerFailure([super.message = "Server unavailable"]);
}

class ValidationFailure extends Failure {
  ValidationFailure(super.message);
}

class AuthenticationFailure extends Failure {
  AuthenticationFailure([super.message = "Invalid login credentials"]);
}

class BookingFailure extends Failure {
  BookingFailure([super.message = "Unable to complete booking"]);
}

class FlightFailure extends Failure {
  FlightFailure([super.message = "Flight not available"]);
}

class UnknownFailure extends Failure {
  UnknownFailure([super.message = "Unexpected error occurred"]);
}
