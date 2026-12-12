import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_routes.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/arabic_normalizer.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/quran/quran_resources.dart';
import 'package:islami_app/model/quran/sura_model.dart';
import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:islami_app/screens/home/tabs/quran/widget/sura_item.dart';
import 'package:provider/provider.dart';

class SuraListWidget extends StatelessWidget {
  final String searchText;

  SuraListWidget({super.key, required String searchText})
    : searchText = ArabicNormalizer.normalize(searchText);

  @override
  Widget build(BuildContext context) {
    List<SuraModel> filteredList = QuranResources.suraList.where((sura) {
      return ArabicNormalizer.normalize(sura.arabicName).contains(searchText) ||
          sura.englishName.toLowerCase().contains(searchText.toLowerCase());
    }).toList();

    return Column(
      spacing: context.height * 0.015,
      crossAxisAlignment: .start,
      children: [
        Text('Suras List', style: AppStyles.bold16White),
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: (){
                context.read<MostRecentProvider>().addSura(filteredList[index]);
                Navigator.pushNamed(
                  context,
                  AppRoutes.suraDetailsRouteName,
                  arguments: filteredList[index],
                );
              },
              child: SuraItem(sura: filteredList[index]),
            );
          },
          separatorBuilder: (context, index) {
            return Divider(
              color: AppColors.whiteColor,
              thickness: context.height * 0.002,
              height: context.height * 0.025,
              indent: context.width * 0.103,
              endIndent: context.width * 0.103,
            );
          },
          itemCount: filteredList.length,
        ),
        SizedBox(height: context.height * 0.005),
      ],
    );
  }
}
