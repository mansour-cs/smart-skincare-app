import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/constens.dart';
import 'package:flutter_application_1/core/wedgits/space_widjet.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({super.key, this.title, this.subTitle, required this.image});

  final String? title;
  final String? subTitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand, // يخلي الصورة تاخد كل الخلفية
      children: [
        // الخلفية (الصورة)
        Image.asset(
          image,
          fit: BoxFit.cover, // تغطي الشاشة كاملة
        ),

        // النصوص فوق الصورة
        Column(
          mainAxisAlignment: MainAxisAlignment.end, // يحط النصوص تحت
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (title != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  title!,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 22,
                    color:Color.fromARGB(255, 104, 60, 100),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            if (subTitle != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                child: Text(
                  subTitle!,
                  style: const TextStyle(
                    fontWeight:FontWeight.bold,
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    color: Color.fromARGB(255, 220, 41, 202),
                  ),
                ),
              ),
            const VerticalSpace(3),
          ],
        ),
      ],
    );
  }
}
