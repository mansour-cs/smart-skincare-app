import 'package:flutter/material.dart';
import 'package:flutter_application_1/onbording/widgets/page_view_item.dart';

class CustomPageView extends StatelessWidget {
  final PageController controller;
  final Function(int) onPageChanged;

  const CustomPageView({
    super.key,
    required this.controller,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: controller,
      onPageChanged: onPageChanged,
      children: const [
        PageViewItem(
          image: 'assets/images/makeup.png',
          title: 'مرحبا بك في تطبيق ماريّا',
          subTitle: 'اكتشفي أحدث صيحات المكياج والعناية بجمالك',
        ),
        PageViewItem(
          image: 'assets/images/skincare.jpg',
          title: 'Delivery on the way',
          subTitle: 'Get your order by speed delivery',
        ),
        PageViewItem(
          image: 'assets/images/11.jpg',
          title: 'Delivery Arrived',
          subTitle: 'Your order has arrived at your place',
        ),
      ],
    );
  }
}
