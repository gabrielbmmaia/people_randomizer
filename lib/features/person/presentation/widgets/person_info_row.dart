import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_text_style_theme.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';

class PersonInfoRow extends StatelessWidget {
  const PersonInfoRow({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.appColors.divider.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: context.appColors.primary.withValues(alpha: 0.7),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: context.appText.s12.medium.copyWith(
                    color: context.appColors.textVariant.withValues(alpha: 0.7),
                  ),
                ),
                4.height,
                Text(value, style: context.appText.s14),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
