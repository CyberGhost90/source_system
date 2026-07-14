import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    Future<void> splashdisplay() async {
      await Future.delayed(const Duration(seconds: 5));
    }

    splashdisplay();
    return Scaffold(body: Center(child: Image.asset('assets/splash.png')));
  }
}
