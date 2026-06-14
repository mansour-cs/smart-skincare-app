import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/splash/presentation/splash_view.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/auth/presentation/login_view.dart';

void main() {
  runApp(const FruitsMarket());
}

class FruitsMarket extends StatelessWidget {
  const FruitsMarket({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const SplashView()),
        GetPage(name: '/login', page: () => const LoginView()),
      ],
    );
  }
}
