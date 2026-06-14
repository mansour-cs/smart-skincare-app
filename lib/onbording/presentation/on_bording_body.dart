import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/wedgits/custom_button.dart';
import 'package:flutter_application_1/core/utils/constens.dart';
import 'package:flutter_application_1/core/utils/size_config.dart';
import 'package:flutter_application_1/onbording/widgets/custom_page_view.dart';

class OnBordingViewBody extends StatefulWidget {
  const OnBordingViewBody({super.key});

  @override
  State<OnBordingViewBody> createState() => _OnBordingViewBodyState();
}

class _OnBordingViewBodyState extends State<OnBordingViewBody> {
  final PageController _controller = PageController();
  int currentPage = 0;

  // 🔥 1) قائمة النصوص حسب رقم الصفحة
  // السبب: أسهل طريقة لتغيير النص بدون if كثيرة
  List<String> buttonTexts = [
   ' Face Creams',      // page 0
    'Skin Care',   // page 1
    'SERUM',           // page 2
  ];
  

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      backgroundColor: KL1,
      body: Stack(
        children: [
          // PageView
          CustomPageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
          ),

          // Skip Button
          Positioned(
            top: MediaQuery.of(context).size.height * .1,
            right: 30,
            child: Text(
              'Skip',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22,
                color: Colors.amberAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // NEXT / START / نصوص أخرى حسب الصفحة
          Positioned(
            left: SizeConfig.defaultSize! * 10,
            right: SizeConfig.defaultSize! * 10,
            bottom: SizeConfig.defaultSize! * 10,

            child: CustomGeneralButton(
              // 🔥 2) هنا نستخدم النص حسب رقم الصفحة
              // السبب: currentPage يعطي رقم الصفحة، ونستخدمه للوصول للنص المناسب
              text: buttonTexts[currentPage],

              onTap: () {
                // 🔥 3) إذا لسه ما وصلنا آخر صفحة → ننتقل للصفحة التالية
                if (currentPage < 2) {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                } else {
                  // 🔥 4) إذا وصلنا آخر صفحة (START) → ننتقل لصفحة أخرى
                  // هنا ضع التنقل للصفحة الرئيسية
                  print("Go to Home Page");
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
