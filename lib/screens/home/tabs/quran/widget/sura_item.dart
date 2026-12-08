import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';

import 'package:islami_app/model/quran/sura_model.dart';

class SuraItem extends StatelessWidget {
  final SuraModel sura;

  const SuraItem({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: context.width * 0.056,
      children: [
        Stack(
          alignment: .center,
          children: [
            Image.asset(AppAssets.suraFrame),
            Text('${sura.number}', style: AppStyles.bold14White),
          ],
        ),
        Column(
          crossAxisAlignment: .start,
          children: [
            Text(sura.englishName, style: AppStyles.bold20White),
            Text('${sura.versesCount} Verses', style: AppStyles.bold14White),
          ],
        ),
        Spacer(),
        Text(sura.arabicName, style: AppStyles.bold20White),
      ],
    );
  }
}
