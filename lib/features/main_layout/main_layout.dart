import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/features/main_layout/hadith_tab/hadith_tab.dart';
import 'package:islami_app/features/main_layout/quran_tan/quran_tab.dart';
import 'package:islami_app/features/main_layout/radio_tab/radio_tab.dart';
import 'package:islami_app/features/main_layout/sebha_tab/sebha_tab.dart';
import 'package:islami_app/features/main_layout/time_tab/time_tab.dart';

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
    RadioTab(),
    TimeTab()
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildIcon({required bool isSelected,required String icon}){
    return isSelected ?
    Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),

        color: ColorsManager.black.withOpacity(0.6),
    ),
    padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
    child: ImageIcon(AssetImage(icon))):ImageIcon(AssetImage(icon));
  }

  BottomNavigationBar _buildBottomNavBar(){
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: _onTab,
      items: [
        BottomNavigationBarItem(
          icon: _buildIcon(isSelected: selectedIndex == 0,icon: IconsAssets.quran),
          label: "quran",
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(isSelected: selectedIndex == 1,icon: IconsAssets.hadith),
          label: "hadith",
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(isSelected: selectedIndex == 2,icon: IconsAssets.sebha),
          label: "sebha",
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(isSelected: selectedIndex == 3,icon: IconsAssets.radio),
          label: "radio",
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(isSelected: selectedIndex == 4,icon: IconsAssets.time),
          label: "time",
        ),
      ],
    );
  }

  void _onTab(int newIndex){
    setState(() {
      selectedIndex = newIndex;
    });
  }
}
