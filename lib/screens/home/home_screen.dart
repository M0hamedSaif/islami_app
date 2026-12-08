import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/screens/home/tabs/hadeth/hadeth_tab.dart';
import 'package:islami_app/screens/home/tabs/quran/quran_tab.dart';
import 'package:islami_app/screens/home/tabs/radio/radio_tab.dart';
import 'package:islami_app/screens/home/tabs/sebha/sebha_tab.dart';
import 'package:islami_app/screens/home/tabs/time/time_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabsList = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  Map<int, String> imageList = {
    0: AppAssets.quranBg,
    1: AppAssets.hadithBg,
    2: AppAssets.sebhaBg,
    3: AppAssets.radioBg,
    4: AppAssets.timeBg,
  };

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          imageList[selectedIndex]!,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          backgroundColor: AppColors.transparentColor,
          bottomNavigationBar: Theme(
            data: Theme.of(context)
                .copyWith(canvasColor: AppColors.primaryColor),
            child: BottomNavigationBar(
              onTap: (index) {
                selectedIndex = index;
                setState(() {});
              },
              currentIndex: selectedIndex,
              items: [
                _builtBottomNavBarItem(
                  icon: AppAssets.quranIcon,
                  label: 'Quran',
                  index: 0,
                ),
                _builtBottomNavBarItem(
                  icon: AppAssets.hadithIcon,
                  label: 'Hadeth',
                  index: 1,
                ),
                _builtBottomNavBarItem(
                  icon: AppAssets.sebhaIcon,
                  label: 'Sebha',
                  index: 2,
                ),
                _builtBottomNavBarItem(
                  icon: AppAssets.radioIcon,
                  label: 'Radio',
                  index: 3,
                ),
                _builtBottomNavBarItem(
                  icon: AppAssets.timeIcon,
                  label: 'Time',
                  index: 4,
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Image.asset(AppAssets.logo),
                Expanded(child: tabsList[selectedIndex]),
              ],
            ),
          ),
        ),
      ],
    );
  }

  BottomNavigationBarItem _builtBottomNavBarItem({
    required String icon,
    required String label,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: selectedIndex == index
          ? Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.width * 0.05,
                vertical: context.height * 0.007,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(66),
                color: AppColors.blackBgColor,
              ),
              child: _NavIcon(icon),
            )
          : _NavIcon(icon),

      label: label,
    );
  }
}

class _NavIcon extends StatelessWidget {
  final String asset;

  const _NavIcon(this.asset);

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);

    return SvgPicture.asset(
      asset,
      width: iconTheme.size,
      height: iconTheme.size,
      colorFilter: ColorFilter.mode(
        iconTheme.color ?? AppColors.blackColor,
        BlendMode.srcIn,
      ),
    );
  }
}
