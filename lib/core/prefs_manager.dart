import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static Future<void> addSuraIndex(String suraIndex) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =
        prefs.getStringList("most_recent_suras_index") ?? [];
    if (mostRecentSurasIndex.contains(suraIndex)) {
      mostRecentSurasIndex.remove(suraIndex);
    }
    if (mostRecentSurasIndex.length > 7) {
      mostRecentSurasIndex.remove(mostRecentSurasIndex.first);
    }
    mostRecentSurasIndex.add(suraIndex);
    prefs.setStringList("most_recent_suras_index", mostRecentSurasIndex);
    print(mostRecentSurasIndex.length);
  }

  static Future<List<SurahModel>> getMostRecentSuras() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =
        prefs.getStringList("most_recent_suras_index") ?? [];
    List<SurahModel> mostRecentSuras = [];
    for (int i = 0; i < mostRecentSurasIndex.length; i++) {
      int index = int.parse(mostRecentSurasIndex[i]);
      SurahModel sura = SurahModel.surahs[index - 1];
      mostRecentSuras.add(sura);
    }
    return mostRecentSuras.reversed.toList();
  }
}
