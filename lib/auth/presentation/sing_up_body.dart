import 'package:flutter/material.dart';
import 'package:flutter_application_1/auth/widgets/custom_text_field.dart';
import 'package:flutter_application_1/auth/widgets/login_button.dart';
import 'package:flutter_application_1/core/utils/constens.dart';

class SingUpBody extends StatefulWidget {
  const SingUpBody({super.key});

  @override
  State<SingUpBody> createState() => _SingUpBodyState();
}

class _SingUpBodyState extends State<SingUpBody> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(width * 0.08),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: height * 0.05),

                CustomTextField(
                  label: "Full Name",
                  controller: nameController,
                  keyboardType: TextInputType.name,
                ),

                SizedBox(height: height * 0.02),

                CustomTextField(
                  label: "Email",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                ),

                SizedBox(height: height * 0.02),

                CustomTextField(
                  label: "Password",
                  controller: passwordController,
                  obscure: hidePassword,
                  keyboardType: TextInputType.visiblePassword,
                ),

                SizedBox(height: height * 0.04),

                LoginButton(
                  text: "Create Account",
                  color: KL1,
                  onTap: () {
                    if (nameController.text.isNotEmpty &&
                        emailController.text.isNotEmpty &&
                        passwordController.text.isNotEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Account Created")),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please fill all fields")),
                      );
                    }
                  },
                ),

                SizedBox(height: height * 0.02),

                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Back"),
                ),

                SizedBox(height: height * 0.05),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
