import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:source_systems/core/errors/error_handler.dart';
import 'package:source_systems/viewmodels/auth_viewmodel.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final AuthViewModel _authViewModel = AuthViewModel();
  final _formKey = GlobalKey<FormState>();


  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController = TextEditingController();


void login() async {

final email=_emailController.text;
final password=_passwordController.text;

  try{
    await _authViewModel.signIn(email, password);
  } catch (e) {
    ErrorHandler.getMessage(context, e);
  }
}

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Login'),
        ),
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
                  decoration: const InputDecoration(labelText: 'Confirm Password'),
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
                  final email = _emailController.text;
                  final password = _passwordController.text;
                  final authViewModel =
                      Provider.of<AuthViewModel>(context, listen: false);
                  final success = await authViewModel.signIn(email, password);
                  if (success) {
                    // Navigate to the next screen or show a success message
                  } else {
                    // Show error message
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content:
                            Text(authViewModel.errorMessage ?? 'Login failed')));
                  }
                },
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      ),
      )
    );
  }

}