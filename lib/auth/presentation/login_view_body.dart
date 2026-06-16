import 'package:flutter/material.dart';
import 'package:flutter_application_1/auth/presentation/sing_up.dart';
import 'package:flutter_application_1/core/utils/constens.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/auth/widgets/custom_text_field.dart';
import 'package:flutter_application_1/auth/widgets/login_button.dart';
import 'package:flutter_application_1/onbording/presentation/on_bording_body.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  bool showForm = false;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // 🔥 التعديل 1:
    // أخذ أبعاد الشاشة مباشرة بدون SizeConfig
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: showForm
            ? _buildLoginForm(width, height)
            : _buildIntro(width, height),
          
      ),
    );
  }

  // الصفحة الأولى
  Widget _buildIntro(double width, double height) {
    return Column(
      key: const ValueKey(1),
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: height * 0.1), // 🔥 التعديل 2: استخدام نسبة من الشاشة

        Text(
          "Welcome",
          style: TextStyle(
            fontSize:
                width * 0.08, // 🔥 التعديل 3: حجم الخط يعتمد على عرض الشاشة
            fontWeight: FontWeight.bold,
            color: KL1,
          ),
        ),



        SizedBox(height: height * 0.07),

        LoginButton(
          text: "Sign in",
          color: KL1,
          onTap: () {
            setState(() {
              showForm = true;
            });
          },
        ),

        SizedBox(height: height * 0.03),

        LoginButton(
          color: KL1,

          text: "Sign Up ",
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SingUp()),
            );
          },
         
        ),
      ],
    );
  }
  // الصفحة الثانية (الفورم)
  Widget _buildLoginForm(double width, double height) {
    return Padding(
      key: const ValueKey(2),
      padding: EdgeInsets.all(width * 0.08), // 🔥 التعديل 5: البادينغ ريسبونسيف
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextField(label: "Email", controller: emailController),

          SizedBox(height: height * 0.02),

          CustomTextField(
            label: "Password",
            controller: passwordController,
            obscure: true,
          ),

          SizedBox(height: height * 0.04),

          LoginButton(
            text: "Login",
            color: KL1,
            onTap: () {
              if (emailController.text.isNotEmpty &&
                  passwordController.text.isNotEmpty) {
                Get.off(() => const OnBordingViewBody());
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please enter email and password"),
                  ),
                );
              }
            },
          ),

          SizedBox(height: height * 0.02),

          TextButton(
            onPressed: () {
              setState(() => showForm = false);
            },
            child: const Text("Back"),
          ),
        ],
      ),
    );
  }
}
