import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami/core/date_utiles.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';

class DownTimer extends StatefulWidget {
  DownTimer({
    super.key,
    required this.getPrayData,
    required this.playAdan,
    required this.stopAdan,
    required this.timeRemaining,
  });

  Duration timeRemaining;
  void Function() getPrayData;
  void Function() playAdan;
  void Function() stopAdan;

  @override
  State<DownTimer> createState() => _DownTimerState();
}

class _DownTimerState extends State<DownTimer> {
  String formatTimer(Duration duration) {
    String hour = duration.inHours.toString().padLeft(2, "0");
    String mun = duration.inMinutes.remainder(60).toString().padLeft(2, "0");
    String sec = duration.inSeconds.remainder(60).toString().padLeft(2, "0");

    return "$hour:$mun:$sec";
  }

  late Timer timer;
  @override
  void initState() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (widget.timeRemaining.inSeconds > 0) {
          widget.timeRemaining -= Duration(seconds: 1);
        } else {
          timer.cancel();
          widget.getPrayData();
          widget.playAdan();
        }
      });
    });
    super.initState();
  }

  bool isMute = false;

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        Text(
          'Next Pray - ',
          style: GoogleFonts.inter(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: ColorsManager.black,
          ),
        ),
        Text(
          formatTimer(widget.timeRemaining),
          style: GoogleFonts.inter(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: ColorsManager.black,
          ),
        ),
        Spacer(),
        InkWell(
          onTap: () {
            setState(() {
              isMute = !isMute;
              if (isMute) {
                widget.stopAdan();
              }
            });
          },
          child: ImageIcon(
            isMute
                ? AssetImage(IconAssets.volumeDown)
                : AssetImage(IconAssets.volumeUP),
          ),
        ),
        Spacer(),
      ],
    );
  }
}
