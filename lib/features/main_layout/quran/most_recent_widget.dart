import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/extensions/context_ex.dart';
import 'package:islami/core/prefs_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/quran/most_recent_sura_item.dart';
import 'package:islami/models/sura_model.dart';

class MostRecentWidget extends StatefulWidget {
  const MostRecentWidget({super.key});

  @override
  State<MostRecentWidget> createState() => MostRecentWidgetState();
}

class MostRecentWidgetState extends State<MostRecentWidget> {
  List<SurahModel> mostRecentSuras = [];
  fetchMostRecentSuras() async {
    mostRecentSuras = await PrefsManager.getMostRecentSuras();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchMostRecentSuras();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: mostRecentSuras.isEmpty ? false : true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Most Recently",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16.sp,
              color: ColorsManager.gold,
            ),
          ),
          SizedBox(height: 10.h),
          SizedBox(
            height: context.getHeight() * 0.21,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) =>
                  MostRecentSuraItem(sura: mostRecentSuras[index]),
              separatorBuilder: (context, index) => SizedBox(width: 5.w),
              itemCount: mostRecentSuras.length,
            ),
          ),
        ],
      ),
    );
  }
}
