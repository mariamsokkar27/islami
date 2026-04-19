import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/core/routes_manager/routes_manager.dart';
import 'package:islami/features/on_boarding/custom_elevated_button.dart';
import 'package:islami/features/on_boarding/on_boarding_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingDetails extends StatefulWidget {
  const OnBoardingDetails({super.key});

  @override
  State<OnBoardingDetails> createState() => _OnBoardingDetailsState();
}

class _OnBoardingDetailsState extends State<OnBoardingDetails> {
  PageController pageController = PageController();
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            onPageChanged: (i) {
              index = i;
              setState(() {});
            },
            controller: pageController,
            children: [
              OnBoardingWidget(
                imagePath: ImageAssets.onBoarding1,
                title: "Welcome To Islami App",
              ),
              OnBoardingWidget(
                imagePath: ImageAssets.onBoarding2,
                title: "Welcome To Islami",
                description: "We Are Very Excited To Have You In Our Community",
                imageWidth: 350.w,
                imageHeight: 400.h,
              ),
              OnBoardingWidget(
                imagePath: ImageAssets.onBoarding3,
                title: "Reading the Quran",
                description: "Read, and your Lord is the Most Generous",
                imageWidth: 350.w,
                imageHeight: 400.h,
              ),
              OnBoardingWidget(
                imagePath: ImageAssets.onBoarding4,
                title: "Bearish",
                description: "Praise the name of your Lord, the Most High",
                imageWidth: 300.w,
                imageHeight: 400.h,
              ),
              OnBoardingWidget(
                imagePath: ImageAssets.onBoarding5,
                title: "Holy Quran Radio",
                description:
                    "You can listen to the Holy Quran Radio through the application for free and easily",
                imageWidth: 200.w,
                imageHeight: 400.h,
              ),
            ],
          ),
          Positioned(
            bottom: 10.h,
            child: Row(
              children: [
                index > 0
                    ? CustomElevatedButton(
                        title: "Back",
                        onPress: () {
                          pageController.previousPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.linear,
                          );
                        },
                      )
                    : SizedBox(width: 90.w),

                SizedBox(width: 80.w),
                SmoothPageIndicator(
                  controller: pageController,
                  count: 5,
                  effect: ExpandingDotsEffect(
                    dotHeight: 10.h,
                    dotWidth: 10.w,
                    dotColor: Colors.black.withOpacity(0.3),
                    activeDotColor: ColorsManager.gold,
                    expansionFactor: 2,
                  ),
                ),
                SizedBox(width: 80.w),

                CustomElevatedButton(
                  title: index == 4 ? "Finish" : "Next",
                  onPress: () {
                    index == 4
                        ? Navigator.pushNamed(context, RoutesManager.mainLayout)
                        : pageController.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.linear,
                          );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
