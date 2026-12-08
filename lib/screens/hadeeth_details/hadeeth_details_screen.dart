import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/hadeeth/hadeeth_model.dart';

class HadeethDetailsScreen extends StatelessWidget {
  const HadeethDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HadeethModel hadeeth =
        ModalRoute.of(context)?.settings.arguments as HadeethModel;

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        title: Text('Hadith ${hadeeth.number}', style: AppStyles.bold20Primary),
        centerTitle: true,
      ),
      body: Column(
        spacing: context.height * 0.008,
        children: [
          Stack(
            alignment: .center,
            children: [
              Padding(
                padding: .symmetric(horizontal: context.width * 0.041),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Image.asset(AppAssets.topLeftCorner),
                    Image.asset(AppAssets.topRightCorner),
                  ],
                ),
              ),
              Text(hadeeth.title, style: AppStyles.bold24Primary),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: .symmetric(horizontal: context.width * 0.055),
              child: Text(
                hadeeth.content,
                textAlign: TextAlign.center,
                textDirection: .rtl,
                style: AppStyles.bold20Primary.copyWith(
                  height: context.height * 0.0021,
                ),
              ),
            ),
          ),
          Image.asset(AppAssets.bottomDecoration),
        ],
      ),
    );
  }
}
