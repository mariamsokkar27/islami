import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:islami/features/main_layout/radio/models/radio_model.dart';
import 'package:islami/features/main_layout/radio/models/reciter_model.dart';
import 'package:islami/features/main_layout/time/models/prayer_response_model.dart';

abstract class ApiManager {
  static const String baseUrl = "https://www.mp3quran.net/api/v3/";
  static const String radiosEndPoint = "radios?language=en";
  static const String recitersEndPoint = "reciters?language=en";
  static Future<RadioModel> getRadios() async {
    try {
      Uri url = Uri.parse(baseUrl + radiosEndPoint);
      Response response = await get(url);
      final json = jsonDecode(response.body);
      RadioModel radioModel = RadioModel.fromJson(json);
      return radioModel;
    } catch (exception) {
      print(exception.toString());
      rethrow;
    }
  }

  static Future<ReciterModel> getReciters() async {
    try {
      Uri url = Uri.parse(baseUrl + recitersEndPoint);
      Response response = await get(url);
      final json = jsonDecode(response.body);
      ReciterModel reciterModel = ReciterModel.fromJson(json);
      return reciterModel;
    } catch (exception) {
      print(exception.toString());
      rethrow;
    }
  }

  static Future<PrayerResponseModel> getPrayingDate() async {
    try {
      String date = DateFormat("dd-MM-yyyy").format(DateTime.now());
      Uri uri = Uri.parse(
        "https://api.aladhan.com/v1/timingsByCity/$date?city=cairo&country=egypt",
      );
      var response = await http.get(uri);
      var jsonResponse = jsonDecode(response.body);
      return PrayerResponseModel.fromJson(jsonResponse);
    } catch (e) {
      rethrow;
    }
  }
}
