import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';

class OnBoardingWidget extends StatelessWidget {
  const OnBoardingWidget({
    super.key,
    required this.imagePath,
    required this.title,
    this.description,
    this.imageWidth,
    this.imageHeight,
  });
  final String imagePath;
  final String title;
  final String? description;
  final double? imageWidth;
  final double? imageHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: REdgeInsets.all(20),
          child: Image.asset(ImageAssets.islamiLogo),
        ),
        Padding(
          padding: REdgeInsets.all(8.0),
          child: Image.asset(imagePath, width: imageWidth, height: imageHeight),
        ),
        SizedBox(height: 10.h),
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24.sp,
            color: ColorsManager.gold,
          ),
        ),
        SizedBox(height: 30.h),
        Text(
          textAlign: TextAlign.center,
          description ?? "",

          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24.sp,
            color: ColorsManager.gold,
          ),
        ),
      ],
    );
  }
}
