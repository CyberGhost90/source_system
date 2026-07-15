import 'package:flutter/material.dart';
import 'package:source_systems/auth/login.dart';
import 'package:source_systems/auth/register.dart';
import 'package:source_systems/views/home.dart';

class RouteManager {
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const Login());
      case register:
        return MaterialPageRoute(builder: (_) => const Register());
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Page not found for ${settings.name}')),
          ),
        );
    }
  }
}
