import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/time/prayer/prayer_resources.dart';

import 'prayer_time_item.dart';


class PrayerTimesCard extends StatelessWidget {
  const PrayerTimesCard({super.key});

  @override
  Widget build(BuildContext context) {

    return AspectRatio(
      aspectRatio: 390 / 301,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.brownColor,
          borderRadius: BorderRadius.circular(40),
          image: DecorationImage(
            image: AssetImage(AppAssets.prayerCardBg),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          spacing: context.height * 0.032,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: context.height * 0.016,
                left: context.width * 0.058,
                right: context.width * 0.058,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    '16 Jul,\n2024',
                    textAlign: TextAlign.center,
                    style: AppStyles.bold16White,
                  ),
                  Column(
                    children: [
                      Text(
                        'Pray Time',
                        style: AppStyles.bold20Black.copyWith(
                          color: Color(0xB3202020),
                        ),
                      ),
                      Text(
                        'Tuesday',
                        style: AppStyles.bold20Black.copyWith(
                          color: Color(0xE6202020),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '09 Muh,\n1446',
                    textAlign: TextAlign.center,
                    style: AppStyles.bold16White,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(

                controller: ScrollController(
                  initialScrollOffset: context.width * 0.175 * 2,
                ),
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(
                  horizontal: context.width * 0.018,
                ),
                itemCount: PrayerResources.prayerList.length,
                separatorBuilder: (context, index) =>
                    SizedBox(width: context.width * 0.018),
                itemBuilder: (context, index) => Center(
                  child: PrayerTimeItem(
                    prayer: PrayerResources.prayerList[index],
                    isSelected: index == 3,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                right: context.width * 0.07,
                bottom: context.height * 0.022,
              ),
              child: Row(
                children: [
                  Spacer(flex: 6),
                  Text.rich(
                    TextSpan(
                      text: 'Next Pray - ',
                      style: AppStyles.bold16Black.copyWith(
                        color: Color(0xB3202020),
                      ),
                      children: [
                        TextSpan(text: '02:32', style: AppStyles.bold16Black),
                      ],
                    ),
                  ),
                  Spacer(flex: 3),
                  SvgPicture.asset(AppAssets.mutedBellIcon),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
