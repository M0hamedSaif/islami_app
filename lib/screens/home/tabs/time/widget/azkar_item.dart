import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/time/azkar/azkar_model.dart';

class AzkarItem extends StatelessWidget {
  final AzkarModel azkar;

  const AzkarItem({
    super.key,
    required this.azkar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primaryColor,
          width: 2,
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: context.width * 0.01,
        vertical: context.height * 0.02,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                azkar.imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: context.height * 0.008),
          Text(
            azkar.title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.bold16White
          ),
        ],
      ),
    );
  }
}