import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/resources/assets_manager.dart';
import 'package:islami/core/resources/colors_manager.dart';
import 'package:islami/features/main_layout/hadith/hadith_tab.dart';
import 'package:islami/features/main_layout/quran/quran_tab.dart';
import 'package:islami/features/main_layout/radio/provider/radio_tab_provider.dart';
import 'package:islami/features/main_layout/radio/radio_tab.dart';
import 'package:islami/features/main_layout/sebha/sebha_tab.dart';
import 'package:islami/features/main_layout/time/time_tab.dart';
import 'package:provider/provider.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  List<Widget> tabs = [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    ChangeNotifierProvider(
      create: (context) => RadioTabProvider(),
      child: RadioTab(),
    ),
    TimeTab(),
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  BottomNavigationBar _buildBottomNavBar() {
    return BottomNavigationBar(
      onTap: _onTap,
      currentIndex: selectedIndex,

      items: [
        BottomNavigationBarItem(
          icon: _buildIcon(
            icon: IconAssets.quran,
            isSelected: selectedIndex == 0,
          ),
          label: "Quran",
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(
            icon: IconAssets.hadith,
            isSelected: selectedIndex == 1,
          ),
          label: "hadith",
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(
            icon: IconAssets.sebha,
            isSelected: selectedIndex == 2,
          ),
          label: "Sebha",
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(
            icon: IconAssets.radio,
            isSelected: selectedIndex == 3,
          ),
          label: "Radio",
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(
            icon: IconAssets.time,
            isSelected: selectedIndex == 4,
          ),
          label: "Time",
        ),
      ],
    );
  }

  Widget _buildIcon({required String icon, required bool isSelected}) {
    return isSelected
        ? Container(
            padding: REdgeInsets.symmetric(vertical: 6, horizontal: 18),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: ImageIcon(AssetImage(icon)),
          )
        : ImageIcon(AssetImage(icon));
  }

  void _onTap(int newIndex) {
    setState(() {
      selectedIndex = newIndex;
    });
  }
}
