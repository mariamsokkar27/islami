import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/radio/provider/radio_tab_provider.dart';
import 'package:islami/features/main_layout/radio/radio_item.dart';
import 'package:islami/features/main_layout/radio/radio_reciters_switcher.dart';
import 'package:islami/features/main_layout/radio/reciter_item.dart';
import 'package:provider/provider.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageAssets.radioBackGround),
          fit: BoxFit.fill,
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(ImageAssets.islamiLogo, width: 300.w),
            const RadioRecitersSwitcher(),
            Consumer<RadioTabProvider>(
              builder: (context, provider, child) {
                if (provider.curValue == 0) {
                  {
                    if (provider.radiosLoading) {
                      return Expanded(
                        child: Center(
                          child: CircularProgressIndicator(
                            color: ColorsManager.gold,
                          ),
                        ),
                      );
                    } else if (provider.radiosFailureMessage.isNotEmpty) {
                      return Expanded(
                        child: Center(
                          child: Text(provider.radiosFailureMessage),
                        ),
                      );
                    } else {
                      return Expanded(
                        child: ListView.separated(
                          padding: REdgeInsets.all(16),
                          itemBuilder: (context, index) =>
                              RadioItem(radio: provider.radios[index]),
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 10.h),
                          itemCount: provider.radios.length,
                        ),
                      );
                    }
                  }
                } else {
                  if (provider.recitersLoading) {
                    return Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: ColorsManager.gold,
                        ),
                      ),
                    );
                  } else if (provider.recitersFailureMessage.isNotEmpty) {
                    return Expanded(
                      child: Center(
                        child: Text(provider.recitersFailureMessage),
                      ),
                    );
                  } else {
                    return Expanded(
                      child: ListView.separated(
                        padding: REdgeInsets.all(16),
                        itemBuilder: (context, index) =>
                            ReciterItem(reciter: provider.reciters[index]),
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 10.h),
                        itemCount: provider.radios.length,
                      ),
                    );
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
