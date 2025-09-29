import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islami/core/utils/asset_manager.dart';
import 'package:islami/core/utils/color_manager.dart';
import 'package:islami/presentation/home/widgets/tabs/hadith/tab/hadith_tab.dart';
import 'package:islami/presentation/home/widgets/tabs/quran/tab/quran_tab.dart';
import 'package:islami/presentation/home/widgets/tabs/radio/tab/radio_tab.dart';
import 'package:islami/presentation/home/widgets/tabs/sebha/tab/sebha_tab.dart';
import 'package:islami/presentation/home/widgets/tabs/time/tab/time_tab.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedIndex = 2;
  List<Widget> tabsList = [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.blackColor,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        destinations: [
          NavigationDestination(
            icon: SvgPicture.asset(
              AssetManager.quranLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.blackColor,
                BlendMode.srcIn,
              ),
            ),
            label: "Quran",
            selectedIcon: SvgPicture.asset(
              AssetManager.quranLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.whiteColor,
                BlendMode.srcIn,
              ),
            ),
          ),
          NavigationDestination(
            icon: SvgPicture.asset(
              AssetManager.hadithLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.blackColor,
                BlendMode.srcIn,
              ),
            ),
            label: "Hadith",
            selectedIcon: SvgPicture.asset(
              AssetManager.hadithLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.whiteColor,
                BlendMode.srcIn,
              ),
            ),
          ),
          NavigationDestination(
            icon: SvgPicture.asset(
              AssetManager.sebhaLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.blackColor,
                BlendMode.srcIn,
              ),
            ),
            label: "Sebha",
            selectedIcon: SvgPicture.asset(
              AssetManager.sebhaLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.whiteColor,
                BlendMode.srcIn,
              ),
            ),
          ),
          NavigationDestination(
            icon: SvgPicture.asset(
              AssetManager.radioLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.blackColor,
                BlendMode.srcIn,
              ),
            ),
            label: "Radio",
            selectedIcon: SvgPicture.asset(
              AssetManager.radioLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.whiteColor,
                BlendMode.srcIn,
              ),
            ),
          ),
          NavigationDestination(
            icon: SvgPicture.asset(
              AssetManager.timeLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.blackColor,
                BlendMode.srcIn,
              ),
            ),
            label: "Time",
            selectedIcon: SvgPicture.asset(
              AssetManager.timeLogo,
              colorFilter: ColorFilter.mode(
                ColorManager.whiteColor,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
      body: tabsList[selectedIndex],
    );
  }
}
