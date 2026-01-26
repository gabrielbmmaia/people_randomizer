import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';

class DsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DsAppBar({
    this.label,
    this.backgroundColor,
    this.iconColors,
    this.actions,
    super.key,
  });

  final String? label;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? iconColors;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: label == null ? null : Text(label!, style: context.appText.s20),
      backgroundColor: backgroundColor ?? context.appColors.background,
      actionsPadding: EdgeInsets.symmetric(horizontal: 8.w),
      scrolledUnderElevation: 0,
      iconTheme: IconThemeData(
        color: iconColors ?? context.appColors.secondary,
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight((kToolbarHeight + 12).h);
}
