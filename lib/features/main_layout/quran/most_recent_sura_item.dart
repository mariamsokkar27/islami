import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/prefs_manager.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/core/routes_manager/routes_manager.dart';
import 'package:islami/features/main_layout/quran/sura_item.dart';
import 'package:islami/models/sura_model.dart';

class MostRecentSuraItem extends StatelessWidget {
  const MostRecentSuraItem({super.key, required this.sura});
  final SurahModel sura;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        PrefsManager.addSuraIndex(sura.index);
        Navigator.pushNamed(
          context,
          RoutesManager.suraDetails,
          arguments: SuraDetailsArguments(sura: sura),
        );
      },
      child: Container(
        height: 200.h,
        width: 360.w,
        decoration: BoxDecoration(
          color: ColorsManager.gold,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Padding(
          padding: REdgeInsets.symmetric(vertical: 12, horizontal: 10),
          child: Row(
            children: [
              Padding(
                padding: REdgeInsets.symmetric(vertical: 16, horizontal: 14),
                child: Column(
                  children: [
                    Text(
                      sura.englishName,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 15.h),
                    Text(
                      sura.arabicName,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      "${sura.ayahCount} Verses  ",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              //SizedBox(width: 20.w),
              Spacer(),
              Image.asset(ImageAssets.mostRecentImg, width: 160.w),
            ],
          ),
        ),
      ),
    );
  }
}
