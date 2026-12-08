import 'package:flutter/material.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
class RadioSwitch extends StatelessWidget {
  final bool isRadio;
  final ValueChanged<bool> onChanged;

  const RadioSwitch({
    super.key,
    required this.isRadio,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.width * 0.012),
      decoration: BoxDecoration(
        color: AppColors.blackBgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildItem(context, 'Radio', true),
          _buildItem(context, 'Reciters', false),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, String title, bool value) {
    bool selected = isRadio == value;
    return Expanded(
      child: InkWell(
        onTap: () => onChanged(value),
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(vertical: context.height * 0.012),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryColor : AppColors.transparentColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            title,
            style: selected ? AppStyles.bold16Black : AppStyles.bold16White,
          ),
        ),
      ),
    );
  }
}