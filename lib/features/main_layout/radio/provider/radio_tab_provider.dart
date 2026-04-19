import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/api/api_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/radio/models/radio_model.dart';
import 'package:islami/features/main_layout/radio/models/reciter_model.dart';
import 'package:just_audio/just_audio.dart';

class RadioTabProvider extends ChangeNotifier {
  RadioTabProvider() {
    getRadios();
  }
  final AudioPlayer player = AudioPlayer();
  int curValue = 0;
  void changeValue(int value) {
    curValue = value;
    notifyListeners();
  }

  int _currSura = 1;
  String get formattedIndex => _currSura.toString().padLeft(3, "0");

  TextStyle textStyleSwitcher(int index) {
    final TextStyle baseStyle = TextStyle(
      color: ColorsManager.black,
      fontSize: 16.sp,
      fontWeight: FontWeight.w700,
    );
    final bool isSelected = curValue == index;
    return isSelected
        ? baseStyle
        : baseStyle.copyWith(color: ColorsManager.white);
  }

  bool radiosLoading = false;
  String radiosFailureMessage = "";
  List<Radios> radios = [];
  Future<void> getRadios() async {
    radiosLoading = true;
    notifyListeners();
    try {
      RadioModel radioModel = await ApiManager.getRadios();
      radios = radioModel.radios ?? [];
      radiosLoading = false;
      notifyListeners();
    } catch (exception) {
      radiosFailureMessage = "Something went wrong , Please try again later";
      radiosLoading = false;
      notifyListeners();
    }
  }

  bool recitersLoading = false;
  String recitersFailureMessage = "";
  List<Reciters> reciters = [];
  Future<void> getReciters() async {
    recitersLoading = true;
    notifyListeners();
    try {
      ReciterModel reciterModel = await ApiManager.getReciters();
      reciters = reciterModel.reciters ?? [];
      recitersLoading = false;
      notifyListeners();
    } catch (exception) {
      recitersFailureMessage = "Something went wrong , Please try again later";
      recitersLoading = false;
      notifyListeners();
    }
  }

  Radios? selectedRadio;
  Future<void> playRadio(Radios radio) async {
    if (selectedRadio == radio) {
      await player.pause();
      selectedRadio = null;
    } else {
      await player.setUrl(radio.url ?? "");
      player.play();
      selectedRadio = radio;
    }
    notifyListeners();
  }

  Radios? selectedRadioForVolume;
  Future<void> changeVolume(Radios radio) async {
    if (selectedRadioForVolume == radio) {
      await player.setVolume(1);
      selectedRadioForVolume = null;
    } else {
      await player.setVolume(0);
      selectedRadioForVolume = radio;
    }
    notifyListeners();
  }

  Reciters? selectedReciter;

  Future<void> playReciter(Reciters reciter) async {
    if (selectedReciter == reciter) {
      await player.pause();
      selectedReciter = null;
    } else {
      String url = "${reciter.moshaf?.first.server}$formattedIndex.mp3";
      await player.setUrl(url);
      player.play();
      selectedReciter = reciter;
    }
    notifyListeners();
  }

  Future<void> nextSura(Reciters reciter) async {
    if (_currSura < 114) {
      _currSura++;
      await player.pause();
      String url = "${reciter.moshaf?.first.server}$formattedIndex.mp3";
      await player.setUrl(url);
      await player.play();
      selectedReciter = reciter;
      notifyListeners();
    }
  }

  Future<void> previousSura(Reciters reciter) async {
    if (_currSura > 1) {
      _currSura--;
      await player.pause();
      String url = "${reciter.moshaf?.first.server}$formattedIndex.mp3";
      await player.setUrl(url);
      player.play();
      selectedReciter = reciter;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    player.stop();
    super.dispose();
  }
}
