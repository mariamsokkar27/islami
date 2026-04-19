import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/colors_manager.dart';

class VerseItem extends StatelessWidget {
  const VerseItem({super.key, required this.verse});
  final String verse;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: ColorsManager.gold,

      child: Padding(
        padding: REdgeInsets.all(8.0),
        child: Text(
          verse,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20.sp,
            color: ColorsManager.black,
          ),
        ),
      ),
    );
  }
}
