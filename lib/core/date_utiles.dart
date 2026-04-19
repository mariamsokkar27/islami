import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:islami/features/main_layout/time/models/prayer_response_model.dart';

class DateFormatter {
  static String fromGregorian(Gregorian gregorianDate) {
    return "${gregorianDate.day} ${gregorianDate.month!.en!.substring(0, 3)},\n ${gregorianDate.year}";
  }

  static String fromHijri(Hijri hijriDate) {
    return "${hijriDate.day} ${hijriDate.month!.en!.substring(0, 3)},\n ${hijriDate.year}";
  }
}

class TimeConverter {
  static String to12Hour(String time) {
    DateTime dateTime = DateFormat("HH:mm").parse(time);
    String time12Hour = DateFormat("hh:mm\na").format(dateTime);
    return time12Hour;
  }
}

class PrayerTime {
  static Map<String, dynamic> sortPrayerTimes(
    Map<String, dynamic> prayerTimes,
  ) {
    DateTime now = DateTime.now();

    var sortedEntries = prayerTimes.entries.toList()
      ..sort((a, b) {
        DateTime timeA = DateFormat("HH:mm").parse(a.value);
        DateTime timeB = DateFormat("HH:mm").parse(b.value);

        DateTime dateTimeA = DateTime(
          now.year,
          now.month,
          now.month,
          timeA.hour,
          timeA.minute,
        );
        DateTime dateTimeB = DateTime(
          now.year,
          now.month,
          now.month,
          timeB.hour,
          timeB.minute,
        );

        if (dateTimeA.isBefore(now) || dateTimeA.isAtSameMomentAs(now)) {
          dateTimeA = dateTimeA.add(const Duration(days: 1));
        }
        if (dateTimeB.isBefore(now) || dateTimeB.isAtSameMomentAs(now)) {
          dateTimeB = dateTimeB.add(const Duration(days: 1));
        }
        return dateTimeA.compareTo(dateTimeB);
      });
    return Map<String, dynamic>.fromEntries(sortedEntries);
  }

  static Map<String, Duration> getNextPrayTime(Map<String, dynamic> prayTime) {
    DateTime now = DateTime.now();
    Map<String, Duration> timeDiff = {};

    prayTime.forEach((prayName, timeString) {
      DateTime prayTime = DateFormat("HH:mm").parse(timeString);

      DateTime dateTime = DateTime(
        now.year,
        now.month,
        now.day,
        prayTime.hour,
        prayTime.minute,
      );

      if (dateTime.isBefore(now) || dateTime.isAtSameMomentAs(now)) {
        dateTime = dateTime.add(Duration(days: 1));
      }

      Duration diff = dateTime.difference(now);

      timeDiff[prayName] = diff;
    });
    return timeDiff;
  }
}
