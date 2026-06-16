import 'package:flutter/material.dart';
import 'package:flutter_application_1/auth/presentation/login_view.dart';
import 'package:flutter_application_1/core/wedgits/custom_button.dart';
import 'package:flutter_application_1/core/utils/constens.dart';
import 'package:flutter_application_1/core/utils/size_config.dart';
import 'package:flutter_application_1/onbording/widgets/custom_page_view.dart';
import 'package:get/get.dart';

class OnBordingViewBody extends StatefulWidget {
  const OnBordingViewBody({super.key});

  @override
  State<OnBordingViewBody> createState() => _OnBordingViewBodyState();
}

class _OnBordingViewBodyState extends State<OnBordingViewBody> {
  final PageController _controller = PageController();
  int currentPage = 0;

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

          // Dots
          Positioned(
            bottom: SizeConfig.defaultSize! * 10,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentPage == index
                      ? SizeConfig.defaultSize! * 2.5
                      : SizeConfig.defaultSize! * 1.5,
                  height: SizeConfig.defaultSize! * 1.5,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? KL1
                        : const Color.fromARGB(
                            255,
                            255,
                            255,
                            255,
                          ).withOpacity(0.4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ),

          // Skip Button
          Positioned(
            top: MediaQuery.of(context).size.height * 1 / 13,
            right: 30,
            child: Text(
              'Skip',
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22,
                color: Colors.amberAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // BACK Button
          Positioned(
            left: SizeConfig.defaultSize! * 5,
            bottom: SizeConfig.defaultSize! * 5,
            child: CustomGeneralButton(
              text: 'BACK',
              onTap: () {
                if (currentPage > 0) {
                  _controller.previousPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
          ),

          // NEXT Button
          Positioned(
            right: SizeConfig.defaultSize! * 5,
            bottom: SizeConfig.defaultSize! * 5,
            child: Opacity(
              opacity: 0.7,
              child: CustomGeneralButton(
                text: currentPage == 2 ? 'START ' : 'NEXT',
                onTap: () {
                  if (currentPage < 2) {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginView(),
                      ),
                    );
                  }
                  
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
