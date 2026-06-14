import 'package:flutter/material.dart';
import 'package:flutter_application_1/auth/presentation/login_view_body.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
            resizeToAvoidBottomInset: true, // مهم جداً
      body: LoginViewBody(),
    );
  }
}
