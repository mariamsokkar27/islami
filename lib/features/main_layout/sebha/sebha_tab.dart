import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/extensions/context_ex.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int index = 0;
  double angle = 20;
  List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
    "أستغفر الله",
    "اللهم صلِّ على محمد",
    "سبحان الله وبحمده",
    "سبحان الله العظيم",
    "اللهم اغفر لي",
    "اللهم ارحمني",
    "اللهم اهدني",
    "اللهم ارزقني",
  ];
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.sizeOf(context).height;
    double screenWidth = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Image.asset(ImageAssets.sebhaBackGround),

        Column(
          children: [
            Padding(
              padding: REdgeInsets.all(12),
              child: Image.asset(ImageAssets.islamiLogo),
            ),
            SizedBox(height: 8.h),
            Text(
              "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
              style: TextStyle(
                fontSize: 40.sp,
                fontWeight: FontWeight.w700,
                color: ColorsManager.white,
              ),
            ),
            SizedBox(height: 80.h),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 116,
                      top: -MediaQuery.sizeOf(context).height * .083,
                      child: Image.asset(
                        ImageAssets.sebhaHead,
                        width: screenWidth * .4,
                        height: screenHeight * .15,
                      ),
                    ),
                    Transform.rotate(
                      angle: angle,
                      child: Image.asset(
                        ImageAssets.sebhaBody,
                        height: screenHeight * .6,
                        width: screenWidth,
                      ),
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        InkWell(
                          onTap: _onClick,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                azkar[index],
                                style: TextStyle(
                                  fontSize: 36.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorsManager.white,
                                ),
                              ),
                              Text(
                                "$counter",
                                style: TextStyle(
                                  fontSize: 36.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorsManager.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _onClick() {
    setState(() {
      if (counter == 33) {
        counter = 0;
        if (index == azkar.length - 1) {
          index = 0;
        } else {
          index++;
        }
      }
      angle -= 10;
      counter++;
    });
  }
}
