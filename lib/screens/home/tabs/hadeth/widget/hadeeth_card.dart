import 'package:flutter/material.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/hadeeth/hadeeth_model.dart';

class HadeethCard extends StatelessWidget {
  final HadeethModel hadeeth;

  const HadeethCard({super.key, required this.hadeeth});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.50,
              child: Image.asset(AppAssets.hadethCardBg, fit: BoxFit.fitWidth),
            ),
          ),

          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.width * 0.028,
                  vertical: context.height * 0.013,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          AppAssets.topLeftCorner,
                          color: AppColors.blackColor,
                        ),
                        Image.asset(
                          AppAssets.topRightCorner,
                          color: AppColors.blackColor,
                        ),
                      ],
                    ),
                    Text(hadeeth.title, style: AppStyles.bold24Black),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.width * 0.062,
                  ),
                  child: Text(
                    hadeeth.content,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: AppStyles.bold16Black.copyWith(
                      height: context.height * 0.00162,
                    ),
                  ),
                ),
              ),
              Image.asset(
                AppAssets.bottomDecoration,
                color: AppColors.brownColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
