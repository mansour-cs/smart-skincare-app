import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/size_config.dart';
import 'package:flutter_application_1/core/utils/constens.dart';
import 'package:flutter_application_1/auth/widgets/custom_text_field.dart';
import 'package:flutter_application_1/auth/widgets/login_button.dart';
import 'package:flutter_application_1/features/splash/presentation/splash_view.dart';
import 'package:flutter_application_1/onbording/presentation/on_bording_body.dart';
import 'package:get/get.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  bool showForm = false;

  // Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return SingleChildScrollView(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: showForm ? _buildLoginForm() : _buildIntro(),
      ),
    );
  }

  // الصفحة الأولى (الصورة + زر Login)
  Widget _buildIntro() {
    return Column(
      key: const ValueKey(1),
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: SizeConfig.defaultSize! * 10),

        Image.asset(
          LOGO,
          height: SizeConfig.defaultSize! * 20,
        ),

        Text(
          "Welcome",
          style: TextStyle(
            fontSize: SizeConfig.defaultSize! * 4,
            fontWeight: FontWeight.bold,
            color: KL1,
          ),
        ),

        SizedBox(height: SizeConfig.defaultSize! * 5),

        LoginButton(
          text: "Login",
          color: KL1,
          onTap: () {
            setState(() {
              showForm = true;
            });
          },
        ),

        SizedBox(height: 20),

        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SplashView()),
            );
          },
          child: const Icon(
            Icons.arrow_back,
            color: Colors.blueAccent,
            size: 30,
          ),
        ),
      ],
    );
  }

  // الصفحة الثانية (حقول تسجيل الدخول)
  Widget _buildLoginForm() {
    return Padding(
      key: const ValueKey(2),
      padding: EdgeInsets.all(SizeConfig.defaultSize! * 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextField(
            label: "Email",
            controller: emailController,
          ),

          SizedBox(height: SizeConfig.defaultSize! * 2),

          CustomTextField(
            label: "Password",
            controller: passwordController,
            obscure: true,
          ),

          SizedBox(height: SizeConfig.defaultSize! * 3),

          LoginButton(
            text: "Login",
            color: KL1,
                  onTap: () {
            // هون بعد التحقق من البيانات
            // مثلاً إذا الإيميل والباسورد صح
            if (emailController.text.isNotEmpty &&
                passwordController.text.isNotEmpty) {
              // انتقال للأون بوردينغ
              Get.off(() => const OnBordingViewBody());
            } else {
              // عرض رسالة خطأ
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please enter email and password")),
              );
            }
          },
        ),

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
