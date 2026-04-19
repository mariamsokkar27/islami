import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/radio/provider/radio_tab_provider.dart';
import 'package:provider/provider.dart';

import 'models/radio_model.dart';

class RadioItem extends StatelessWidget {
  const RadioItem({super.key, required this.radio});
  final Radios radio;
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      height: 150.h,
      width: 400.w,
      decoration: BoxDecoration(
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Image.asset(ImageAssets.hadithCardBottomImage),
          Consumer<RadioTabProvider>(
            builder: (context, provider, child) {
              return Padding(
                padding: REdgeInsets.symmetric(vertical: 16, horizontal: 8),
                child: Column(
                  children: [
                    Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      radio.name ?? "",
                      style: TextStyle(
                        color: ColorsManager.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                      ),
                    ),
                    Spacer(),
                    //  SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // InkWell(
                        //   onTap: () {
                        //     provider.playRadio(radio);
                        //   },
                        //   child: Image.asset(
                        //     provider.selectedRadio == radio
                        //         ? IconAssets.pause
                        //         : IconAssets.play,
                        //     width: 40.w,
                        //   ),
                        // ),
                        IconButton(
                          onPressed: () {
                            provider.playRadio(radio);
                          },
                          icon: provider.selectedRadio == radio
                              ? Icon(Icons.pause_rounded)
                              : Icon(Icons.play_arrow_rounded),
                          iconSize: 50,
                          color: ColorsManager.black,
                        ),
                        SizedBox(width: 5.w),
                        InkWell(
                          onTap: () {
                            provider.changeVolume(radio);
                          },
                          child: Image.asset(
                            provider.selectedRadioForVolume == radio
                                ? IconAssets.volumeDown
                                : IconAssets.volumeUP,
                            width: 35.w,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
