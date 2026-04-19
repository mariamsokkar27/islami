import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami/core/extensions/context_ex.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/quran/most_recent_sura_item.dart';
import 'package:islami/features/main_layout/quran/most_recent_widget.dart';
import 'package:islami/features/main_layout/quran/sura_item.dart';
import 'package:islami/models/sura_model.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SurahModel> filteredList = SurahModel.surahs;
  var mostRecentKey = GlobalKey<MostRecentWidgetState>();
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(ImageAssets.quranBackGround),
        SingleChildScrollView(
          child: Padding(
            padding: REdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  child: Image.asset(ImageAssets.islamiLogo),
                ),
                SizedBox(height: 21.h),
                TextField(
                  onChanged: (input) {
                    filterSurasWithSearchKey(input);
                  },
                  cursorColor: ColorsManager.gold,
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: ColorsManager.gold,
                  ),
                  decoration: InputDecoration(
                    prefixIcon: Padding(
                      padding: REdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 8,
                      ),
                      child: ImageIcon(AssetImage(IconAssets.quran)),
                    ),
                    prefixIconColor: ColorsManager.gold,

                    labelText: "Sura Name",
                    labelStyle: GoogleFonts.inter(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorsManager.gold,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide(
                        color: ColorsManager.gold,
                        width: 2.w,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide(
                        color: ColorsManager.gold,
                        width: 2.w,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 21.h),

                MostRecentWidget(key: mostRecentKey),
                SizedBox(height: 10.h),
                Text(
                  "suras List",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.sp,
                    color: ColorsManager.gold,
                  ),
                ),
                SizedBox(height: 10.h),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) => SuraItem(
                    sura: filteredList[index],
                    mostRecentKey: mostRecentKey,
                  ),
                  separatorBuilder: (context, index) => Divider(
                    thickness: 2,
                    color: ColorsManager.white,
                    endIndent: 20.w,
                    indent: 20.w,
                  ),
                  itemCount: filteredList.length,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void filterSurasWithSearchKey(String searchKey) {
    filteredList = SurahModel.surahs
        .where(
          (sura) =>
              sura.englishName.toLowerCase().contains(searchKey.toLowerCase()),
        )
        .toList();
    setState(() {});
  }
}
