import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
typedef OnSearchChanged = void Function(String value);
class SearchWidget extends StatelessWidget {
  final OnSearchChanged onChanged;

  const SearchWidget({super.key,required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: AppStyles.bold16White,
      cursorColor: AppColors.primaryColor,
      decoration: InputDecoration(
        enabledBorder: _builtDecorationBorder(context: context),
        focusedBorder: _builtDecorationBorder(context: context),
        hintText: 'Sura Name',
        hintStyle: AppStyles.bold16White,
        prefixIcon: Padding(
          padding: .only(
            top: context.height * 0.016,
            bottom: context.height * 0.016,
            left: context.width * 0.036,
            right: context.width * 0.036,
          ),
          child: SvgPicture.asset(AppAssets.quranSearchIcon,),
        ),
      ),
    );
  }

  OutlineInputBorder _builtDecorationBorder({required BuildContext context}) {
    return OutlineInputBorder(
      borderRadius: .circular(10),
      borderSide: .new(
        width: context.width * 0.005,
        color: AppColors.primaryColor,
      ),
    );
  }
}
