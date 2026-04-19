import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/quran/sura_item.dart';
import 'package:islami/features/main_layout/quran/verse_item.dart';
import 'package:islami/models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  late SuraDetailsArguments suraArgument;
  String suraContent = "";
  List<String> suraVerses = [];
  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    suraArgument =
        ModalRoute.of(context)?.settings.arguments as SuraDetailsArguments;
    loadSuraContent(suraArgument.sura.index);
  }

  @override
  void dispose() {
    suraArgument.mostRecentKey?.currentState?.fetchMostRecentSuras();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(suraArgument.sura.englishName)),
      body: Padding(
        padding: REdgeInsets.all(8.0),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  suraArgument.sura.arabicName,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorsManager.gold,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      ImageAssets.leftCorner,
                      width: 92.w,
                      height: 92.h,
                    ),

                    Image.asset(
                      ImageAssets.rightCorner,
                      width: 92.w,
                      height: 92.h,
                    ),
                  ],
                ),
              ],
            ),
            Expanded(
              child: suraVerses.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.gold,
                      ),
                    )
                  : ListView.builder(
                      itemBuilder: (context, index) =>
                          VerseItem(verse: suraVerses[index]),
                      itemCount: suraVerses.length,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void loadSuraContent(String index) async {
    String filePath = "assets/files/suras/$index.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> suraLines = fileContent.trim().split("\n");
    for (int i = 0; i < suraLines.length; i++) {
      suraLines[i] += "[${i + 1}]";
    }
    suraVerses = suraLines;
    setState(() {});
  }
}
