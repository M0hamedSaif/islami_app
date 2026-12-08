import 'package:flutter/material.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/time/azkar/azkar_model.dart';
import 'package:islami_app/model/time/azkar/azkar_resources.dart';

import 'azkar_item.dart';

class AzkarSection extends StatelessWidget {
  const AzkarSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<AzkarModel>items = AzkarResources.azkarList;

    return Expanded(
      child: Column(
        spacing: context.height * 0.021 ,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Azkar',
            style: AppStyles.bold16White
          ),

          Expanded(
            child: GridView.builder(
              padding: .only(bottom: context.height * 0.02),
              itemCount: items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: context.width * 0.04,
                mainAxisSpacing: context.height * 0.021,
                childAspectRatio: 185/259,
              ),
              itemBuilder: (context, index) {
                return AzkarItem(azkar: items[index]);
              },
            ),
          ),

        ],
      ),
    );
  }
}