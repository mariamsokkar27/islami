import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/models/hadith_model.dart';

class HadithItem extends StatefulWidget {
  const HadithItem({super.key, required this.index});
  final int index;

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadith;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadith(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 8),
      height: 618.h,
      width: 400.w,
      decoration: BoxDecoration(
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            ImageAssets.hadithCardBackGround,
            color: ColorsManager.black.withOpacity(0.3),
          ),
          Positioned(
            top: 522,
            right: 5,
            left: 5,
            child: Image.asset(ImageAssets.hadithCardBottomImage, width: 400.w),
          ),
          Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        ImageAssets.leftCorner,
                        color: ColorsManager.black,
                        height: 110.h,
                        width: 95.w,
                      ),
                      Image.asset(
                        ImageAssets.rightCorner,
                        color: ColorsManager.black,
                        height: 110.h,
                        width: 95.w,
                      ),
                    ],
                  ),
                  Text(
                    hadith?.title ?? "",
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorsManager.black,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: hadith == null
                    ? CircularProgressIndicator(color: ColorsManager.black)
                    : SingleChildScrollView(
                        child: Padding(
                          padding: REdgeInsets.all(5.0),
                          child: Text(
                            textAlign: TextAlign.center,
                            hadith?.content ?? "",
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 18.sp,
                              color: ColorsManager.black,
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void loadHadith(int index) async {
    String filePath = "assets/files/hadith/h$index.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> hadithLines = fileContent.split("\n");
    String title = hadithLines[0];
    hadithLines.removeAt(0);
    String content = hadithLines.join();
    hadith = HadithModel(title: title, content: content);
    setState(() {});
  }
}
