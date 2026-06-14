import 'package:flutter/material.dart';
import 'package:flutter_application_1/onbording/presentation/on_bording_body.dart';

class OnBordingView extends StatelessWidget {
  const OnBordingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
            resizeToAvoidBottomInset: false, // مهم جداً
      body: OnBordingViewBody(),
    );
  }
}
