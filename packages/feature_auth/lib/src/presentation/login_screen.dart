import 'package:flutter/material.dart';

/// Placeholder login screen until auth UI is implemented.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: const Center(
        child: Text('Login (placeholder)'),
      ),
    );
  }
}
