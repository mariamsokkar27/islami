import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/features/main_layout/hadith/hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(ImageAssets.hadithBackGround),
        Column(
          children: [
            Center(
              child: Padding(
                padding: REdgeInsets.only(top: 10),
                child: Image.asset(ImageAssets.islamiLogo, width: 300.w),
              ),
            ),
            Expanded(
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 600,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.2,
                ),
                items: List.generate(50, (index) => index + 1).map((item) {
                  return Builder(
                    builder: (BuildContext context) {
                      return HadithItem(index: item);
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
