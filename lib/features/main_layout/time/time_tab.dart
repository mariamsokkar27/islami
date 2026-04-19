import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami/core/api/api_manager.dart';
import 'package:islami/core/date_utiles.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/time/models/prayer_response_model.dart';
import 'package:islami/features/main_layout/time/time_card.dart';
import 'package:islami/features/main_layout/time/time_counter.dart';
import 'package:just_audio/just_audio.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  @override
  AudioPlayer audioPlayer = AudioPlayer();
  void playAdan() {
    audioPlayer.setUrl("https://www.islamcan.com/audio/adhan/azan16.mp3");
    audioPlayer.play();
  }

  void stopAdan() {
    audioPlayer.stop();
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageAssets.timeBackGround),
          fit: BoxFit.fill,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.,
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 10.h),
            Image.asset(ImageAssets.islamiLogo),
            SizedBox(height: 8.h),
            FutureBuilder(
              future: ApiManager.getPrayingDate(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator(color: ColorsManager.gold);
                } else if (snapshot.hasError) {
                  return Text(("Something went wrong"));
                }
                PrayerResponseModel data = snapshot.data!;
                Map<String, dynamic> prayerTimes = PrayerTime.sortPrayerTimes(
                  data.data!.timings!.toJson(),
                );
                Map<String, Duration> nextPray = PrayerTime.getNextPrayTime(
                  prayerTimes,
                );
                return Container(
                  height: 370.h,
                  width: 390.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.r),
                    color: ColorsManager.brown,
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: REdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormatter.fromGregorian(
                                data.data!.date!.gregorian!,
                              ),
                              style: GoogleFonts.inter(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w700,
                                color: ColorsManager.white,
                              ),
                            ),

                            Text(
                              textAlign: TextAlign.center,
                              "Pray Time\n ${data.data!.date!.gregorian!.weekday!.en!}",
                              style: GoogleFonts.inter(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w700,
                                color: ColorsManager.white,
                              ),
                            ),
                            Text(
                              DateFormatter.fromHijri(data.data!.date!.hijri!),
                              style: GoogleFonts.inter(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w700,
                                color: ColorsManager.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 300.h,
                          width: 390.w,
                          decoration: BoxDecoration(
                            color: ColorsManager.gold,
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Padding(
                                padding: REdgeInsets.only(top: 16),
                                child: CarouselSlider.builder(
                                  options: CarouselOptions(
                                    height: 150,
                                    enlargeCenterPage: true,
                                    enlargeFactor: 0.2,
                                    //aspectRatio: 2,
                                    viewportFraction: 0.3,
                                  ),
                                  itemCount: prayerTimes.length,
                                  itemBuilder: (context, index, realIndex) {
                                    return TimeCard(
                                      prayName: prayerTimes.keys.elementAt(
                                        index,
                                      ),
                                      prayTime: TimeConverter.to12Hour(
                                        prayerTimes.values.elementAt(index),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              DownTimer(
                                getPrayData: () {
                                  ApiManager.getPrayingDate();
                                },
                                playAdan: playAdan,
                                stopAdan: stopAdan,
                                timeRemaining:
                                    nextPray[prayerTimes.keys.first]!,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 10.h),
            Text(
              textAlign: TextAlign.start,
              'Azkar',
              style: GoogleFonts.inter(
                color: ColorsManager.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            //,
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(8),
                      //width: 185,
                      //height: 260,
                      decoration: BoxDecoration(
                        color: ColorsManager.black,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: ColorsManager.gold,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Image.asset(ImageAssets.morningAzkar),
                          SizedBox(height: 10.h),
                          Text(
                            'Morning Azkar',
                            style: GoogleFonts.inter(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: ColorsManager.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(8),
                      //width: 185,
                      //height: 260,
                      decoration: BoxDecoration(
                        color: ColorsManager.black,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: ColorsManager.gold,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Image.asset(ImageAssets.eveningAzkar),
                          SizedBox(height: 10.h),
                          Text(
                            'Evening Azkar',
                            style: GoogleFonts.inter(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: ColorsManager.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
