import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/constens.dart';
import 'package:flutter_application_1/onbording/presentation/on_bording_view.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/core/utils/size_config.dart';
import 'package:shimmer/shimmer.dart'; // مكتبة shimmer

class SplashBody extends StatefulWidget {
  const SplashBody({super.key});

  @override
  State<SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<SplashBody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slideAnimation;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true); // تكرار الأنيميشن

    // حركة من أسفل إلى أعلى مع قفزة
    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.bounceOut,
      ),
    );

    animationController.forward();
    goToNextView();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return SizedBox.expand(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: animationController,
            builder: (context, child) {
              return SlideTransition(
                position: slideAnimation,
                child: Center(
                  child: Container(
                    // Glow نابض حوالين اللوغو
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: KL1.withOpacity(
                              0.6 * animationController.value),
                          blurRadius: 30 * animationController.value,
                          spreadRadius: 10 * animationController.value,
                        ),
                      ],
                    ),
                    // Shimmer على اللوغو نفسه فقط
                    child: Shimmer.fromColors(
                      baseColor: Colors.white,
                      highlightColor:
                          const Color.fromARGB(255, 255, 68, 221),
                      child: Image.asset(
                        'assets/images/TOP2.png',
                        width: MediaQuery.of(context).size.width * 0.5,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void goToNextView() {
  Future.delayed(const Duration(seconds: 3), () {
  Get.offAll(
  () => const OnBordingView(),
  transition: Transition.circularReveal,
  duration: const Duration(seconds: 2),
);
  });
}

}
