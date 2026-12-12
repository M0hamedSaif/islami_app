import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_routes.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/quran/sura_model.dart';

import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:provider/provider.dart';

class MostRecentWidget extends StatelessWidget {
  const MostRecentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<SuraModel> list = context.watch<MostRecentProvider>().recentList;

    if (list.isEmpty) return SizedBox();

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text('Most Recently', style: AppStyles.bold16White),
        SizedBox(
          height: context.height * 0.17,
          child: ListView.separated(
            scrollDirection: .horizontal,
            itemCount: list.length,
            separatorBuilder: (context, index) {
              return SizedBox(width: context.width * 0.027);
            },
            itemBuilder: (context, index) {
              SuraModel sura = list[index];
              return InkWell(
                onTap: () {
                  context.read<MostRecentProvider>().addSura(sura);
                  Navigator.pushNamed(
                    context,
                    AppRoutes.suraDetailsRouteName,
                    arguments: sura,
                  );
                },
                child: Container(
                  padding: .symmetric(
                    horizontal: context.width * 0.037,
                    vertical: context.height * 0.01,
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
                        spacing: context.height * 0.009,
                        children: [
                          Text(sura.englishName, style: AppStyles.bold24Black),
                          Text(sura.arabicName, style: AppStyles.bold24Black),
                          Text(
                            '${sura.versesCount} Verses',
                            style: AppStyles.bold14Black,
                          ),
                        ],
                      ),
                      Image.asset(AppAssets.quranMostRecent),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}