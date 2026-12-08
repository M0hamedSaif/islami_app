import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/radio/radio_model.dart';

class RadioCard extends StatelessWidget {
  final RadioModel radio;

  const RadioCard({super.key, required this.radio});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.137,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: radio.isPlaying ? 0.66 : 1,
              child: Image.asset(
                radio.isPlaying ? AppAssets.sound : AppAssets.bottomDecoration,
                width: double.infinity,

                color: AppColors.blackCardColor,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: context.height * 0.042,
            children: [
              Text(
                radio.isRadio ? 'Radio ${radio.name}' : radio.name,
                style: AppStyles.bold20Black,
              ),
              SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: context.width * 0.065,
                  children: [
                    SizedBox(width: context.width * 0.11),

                    SvgPicture.asset(
                      radio.isPlaying
                          ? AppAssets.pauseIcon
                          : AppAssets.playIcon,
                      height: context.height * 0.04,
                    ),
                    SvgPicture.asset(
                      radio.isMuted
                          ? AppAssets.mutedVolumeIcon
                          : AppAssets.volumeIcon,
                      height: radio.isMuted
                          ? context.height * 0.0415
                          : context.height * 0.031,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
