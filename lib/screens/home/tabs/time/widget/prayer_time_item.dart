import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/time/prayer/prayer_time_model.dart';

class PrayerTimeItem extends StatelessWidget {
  final PrayerTimeModel prayer;
  final bool isSelected;

  const PrayerTimeItem({
    super.key,
    required this.prayer,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width * (isSelected ? 0.242 : 0.2),
      height: context.height * (isSelected ? 0.137 : 0.113),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.blackColor, AppColors.brownColor],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: context.height * 0.005,
        children: [
          Text(prayer.name, style: isSelected?AppStyles.bold16White:AppStyles.bold14White),
          Text(
            prayer.time,
            style: isSelected ? AppStyles.bold32White : AppStyles.bold24White,
          ),
          Text(prayer.period, style: isSelected?AppStyles.bold16White:AppStyles.bold14White),
        ],
      ),
    );
  }
}