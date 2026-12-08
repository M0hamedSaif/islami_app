import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';

class MostRecentWidget extends StatelessWidget {
  const MostRecentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text('Most Recently', style: AppStyles.bold16White),
        SizedBox(
          height: context.height * 0.17,
          child: ListView.separated(
            scrollDirection: .horizontal,
            itemBuilder: (context, index) {
              return Container(
                padding: .symmetric(
                  horizontal:  context.width*0.037,
                  vertical: context.height*0.01
                ),
                decoration: BoxDecoration(
                  borderRadius: .circular(20),
                  color: AppColors.primaryColor,
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: .spaceEvenly,
                      crossAxisAlignment: .start,
                      spacing:context.height * 0.009 ,
                      children: [
                        Text('Al-Anbiya', style: AppStyles.bold24Black),
                        Text('الأنبياء', style: AppStyles.bold24Black),
                        Text('112 Verses', style: AppStyles.bold14Black),
                      ],
                    ),
                    Image.asset(AppAssets.quranMostRecent)
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(width: context.width * 0.027);
            },
            itemCount: 20,
          ),
        ),
      ],
    );
  }
}
