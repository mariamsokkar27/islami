import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/prefs_manager.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/core/resources/constant_manager.dart';
import 'package:islami/core/routes_manager/routes_manager.dart';
import 'package:islami/features/main_layout/quran/most_recent_widget.dart';
import 'package:islami/models/sura_model.dart';

class SuraItem extends StatelessWidget {
  SuraItem({super.key, required this.sura, required this.mostRecentKey});
  SurahModel sura;
  GlobalKey<MostRecentWidgetState> mostRecentKey;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        PrefsManager.addSuraIndex(sura.index);
        Navigator.pushNamed(
          context,
          RoutesManager.suraDetails,
          arguments: SuraDetailsArguments(
            sura: sura,
            mostRecentKey: mostRecentKey,
          ),
        );
      },
      child: Container(
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(ImageAssets.suraNumImage, width: 60.w),
                Text(
                  "${sura.index}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: ColorsManager.white,
                  ),
                ),
              ],
            ),
            SizedBox(width: 25.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sura.englishName,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  " ${sura.ayahCount}-Verses ",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.white,
                  ),
                ),
              ],
            ),
            Spacer(),
            Text(
              sura.arabicName,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: ColorsManager.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SuraDetailsArguments {
  SurahModel sura;
  GlobalKey<MostRecentWidgetState>? mostRecentKey;
  SuraDetailsArguments({required this.sura, this.mostRecentKey});
}
