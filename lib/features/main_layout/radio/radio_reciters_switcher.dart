import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/radio/provider/radio_tab_provider.dart';
import 'package:provider/provider.dart';

class RadioRecitersSwitcher extends StatelessWidget {
  const RadioRecitersSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 16),
      child: AnimatedToggleSwitch<int>.size(
        textDirection: TextDirection.ltr,
        current: context.watch<RadioTabProvider>().curValue,
        values: const [0, 1],
        iconOpacity: 1,
        indicatorSize: Size(
          MediaQuery.sizeOf(context).width * .5,
          double.infinity,
        ),
        onTap: (props) {
          if (props.tapped?.index == 0) {
            context.read<RadioTabProvider>().getRadios();
          } else {
            context.read<RadioTabProvider>().getReciters();
          }
        },
        iconList: [
          Text(
            "Radio",
            style: context.read<RadioTabProvider>().textStyleSwitcher(0),
          ),
          Text(
            "Reciters",
            style: context.read<RadioTabProvider>().textStyleSwitcher(1),
          ),
        ],
        borderWidth: 0,
        iconAnimationType: AnimationType.onHover,
        style: ToggleStyle(
          borderColor: Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
          backgroundColor: ColorsManager.black.withValues(alpha: .7),
          indicatorColor: ColorsManager.gold,
        ),
        onChanged: (value) =>
            context.read<RadioTabProvider>().changeValue(value),
      ),
    );
  }
}
