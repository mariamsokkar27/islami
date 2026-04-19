import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/radio/models/reciter_model.dart';
import 'package:islami/features/main_layout/radio/provider/radio_tab_provider.dart';
import 'package:provider/provider.dart';

class ReciterItem extends StatelessWidget {
  const ReciterItem({super.key, required this.reciter});
  final Reciters reciter;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      height: 150.h,
      width: 400.w,
      decoration: BoxDecoration(
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Image.asset(ImageAssets.hadithCardBottomImage),
          Consumer<RadioTabProvider>(
            builder: (context, provider, child) {
              return Padding(
                padding: REdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      // maxLines: 1,
                      // overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      reciter.name ?? "",
                      style: TextStyle(
                        color: ColorsManager.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                      ),
                    ),
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            provider.previousSura(reciter);
                          },
                          icon: Icon(
                            Icons.skip_previous_rounded,
                            color: ColorsManager.black,
                            size: 50,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            provider.playReciter(reciter);
                          },
                          icon: Icon(
                            provider.selectedReciter == reciter
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: ColorsManager.black,
                            size: 50,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            provider.nextSura(reciter);
                          },
                          icon: Icon(
                            Icons.skip_next_rounded,
                            color: ColorsManager.black,
                            size: 50,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
