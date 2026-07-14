import 'app_exception.dart';
import 'error_messages.dart';
import 'package:flutter/material.dart';

class ErrorHandler {
  static void getMessage(BuildContext context, dynamic error) {
    final message = _messageFor(error);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  static String _messageFor(dynamic error) {
    switch (error.runtimeType) {
      case NetworkException:
        return ErrorMessages.noInternet;
      case ServerException:
        return ErrorMessages.serverError;
      case AuthenticationException:
        return ErrorMessages.invalidLogin;
      case AuthorizationException:
        return ErrorMessages.unauthorized;
      case BookingException:
        return ErrorMessages.bookingFailed;
      case FlightNotFoundException:
        return ErrorMessages.flightUnavailable;
      case RequestTimeoutException:
        return ErrorMessages.timeout;
      case ValidationException:
        return (error as ValidationException).message;
      default:
        return ErrorMessages.unknown;
    }
  }
}
