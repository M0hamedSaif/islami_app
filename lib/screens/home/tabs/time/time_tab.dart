import 'package:flutter/material.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/screens/home/tabs/time/widget/azkar_section.dart';
import 'widget/prayer_times_card.dart';
class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.width * 0.046),
      child: Column(
        spacing: context.height*0.021,
        children: [
          PrayerTimesCard(),
          AzkarSection(),
        ],
      ),
    );
  }
}
