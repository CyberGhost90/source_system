import 'package:flutter/material.dart';
import 'package:source_systems/core/errors/error_handler.dart';
import 'package:source_systems/routes/route_manager.dart';
import 'package:source_systems/viewmodels/auth_viewmodel.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final AuthViewModel _authViewModel = AuthViewModel();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController =
      TextEditingController();

  Future<bool> register() async {
    final email = _emailController.text;
    final password = _passwordController.text;
    final confirmpassword = _confirmpasswordController.text;

    if (password != confirmpassword) {
      ErrorHandler.getMessage(context, 'Passwords do not match');
      return false;
    }

    try {
      final success = await _authViewModel.signUp(email, password);
      return success;
    } catch (e) {
      ErrorHandler.getMessage(context, e);
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        appBar: AppBar(title: const Text('Register')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _confirmpasswordController,
                  decoration: const InputDecoration(
                    labelText: 'Confirm Password',
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () async {
                    final success = await register();
                    if (success) {
                      // Navigate to the next screen or show a success message
                      Navigator.pushAndRemoveUntil(
                        context,
                        RouteManager.generateRoute(
                          const RouteSettings(name: RouteManager.home),
                        ),
                        (route) => false,
                      );
                    }
                  },
                  child: const Text('Register Account'),
                ),
                const SizedBox(height: 16),
                Text(key: _formKey, 'Already have an account?'),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      RouteManager.generateRoute(
                        const RouteSettings(name: RouteManager.login),
                      ),
                      (route) => false,
                    );
                  },
                  child: const Text('Login here'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
