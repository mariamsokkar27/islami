import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami/core/resources/colors_manager.dart';

class TimeCard extends StatelessWidget {
  const TimeCard({super.key, required this.prayName, required this.prayTime});
  final String prayName;
  final String prayTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 128.h,
      width: 105.w,

      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ColorsManager.black,
            ColorsManager.black.withOpacity(0.7),
            ColorsManager.black.withOpacity(0.5),
          ],
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            prayName,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w700,
              fontSize: 18.sp,
              color: ColorsManager.white,
            ),
          ),
          Text(
            textAlign: TextAlign.center,
            prayTime,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w700,
              fontSize: 24.sp,
              color: ColorsManager.white,
            ),
          ),
        ],
      ),
    );
  }
}
