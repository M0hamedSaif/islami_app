import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  List<String> azkar = [
    'سُبْحَانَ اللَّهِ',
    'الْحَمْدُ لِلَّهِ',
    'اللَّهُ أَكْبَرُ',
  ];
  int counter = 0;
  int zikrIndex = 0;
  double turns = 0;
  int zikrLimit = 33;
  bool isWaiting = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: context.width * 0.058,
        left: context.width * 0.058,

        top: context.height * 0.017,
      ),
      child: Column(
        children: [
          Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى", style: AppStyles.bold36White),

          Expanded(
            child: GestureDetector(
              onTap: () {
                if (isWaiting) return;

                setState(() {
                  counter++;
                  turns += 1 / zikrLimit;
                });

                if (counter >= zikrLimit) {
                  isWaiting = true;
                  Future.delayed(Duration(milliseconds: 500), () {
                    if (!mounted) return;
                    setState(() {
                      counter = 0;
                      zikrIndex = (zikrIndex + 1) % azkar.length;
                      isWaiting = false;
                    });
                  });
                }
              },
              child: Stack(
                alignment: Alignment(0, 0.28),
                children: [
                  AnimatedRotation(
                    turns: turns,
                    duration: Duration(milliseconds: 180),
                    alignment: Alignment(0.02, 0.17),
                    child: Image.asset(AppAssets.sebha, fit: .contain),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      Text(azkar[zikrIndex], style: AppStyles.bold36White),
                      SizedBox(height: context.height * 0.017),
                      Text('$counter', style: AppStyles.bold36White),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
