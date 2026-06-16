import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/size_config.dart';
import 'package:flutter_application_1/core/wedgits/space_widjet.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({
    super.key,
    this.title,
    this.subTitle,
    required this.image,
  });

  final String? title;
  final String? subTitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // الخلفية
        Image.asset(
          image,
          fit: BoxFit.cover,
        ),

        // العنوان Positioned
        if (title != null)
          Positioned(
            left: SizeConfig.defaultSize! * 10,
            top: SizeConfig.defaultSize! *70,
            child: Opacity(
              opacity: 0.7,
              child: Text(
                title!,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 22,
                  color: Color.fromARGB(255, 3, 2, 3),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

        // النصوص السفلية
        Positioned(
          bottom: SizeConfig.defaultSize! * 4,
              top: SizeConfig.defaultSize! *75,

          left: 0,
          right: 0,
          child: Column(
            children: [
              if (subTitle != null)
                Text(
                  subTitle!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    color: Color.fromARGB(255, 137, 66, 130),
                  ),
                ),
              const VerticalSpace(3),
            ],
          ),
        ),
      ],
    );
  }
}
