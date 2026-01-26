import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';

enum _AppButtonType { fill, butt, outline }

class AppButton extends StatelessWidget {
  const AppButton._({
    required this.text,
    required this.onPressed,
    required this.isLoading,
    required this.isDisabled,
    required this.type,
    required this.isExpanded,
    required this.backgroundColor,
    required this.textColor,
    required this.leading,
    super.key,
  });

  factory AppButton.fill({
    required String text,
    required VoidCallback onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    bool isExpanded = true,
    Widget? leading,
    Color? backgroundColor,
    Color? textColor,
    Key? key,
  }) {
    return AppButton._(
      text: text,
      type: _AppButtonType.fill,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isExpanded: isExpanded,
      backgroundColor: backgroundColor,
      textColor: textColor,
      leading: leading,
      key: key,
    );
  }

  factory AppButton.butt({
    required String text,
    required VoidCallback onPressed,
    Widget? leading,
    Color? textColor,
    bool isLoading = false,
    bool isDisabled = false,
    bool isExpanded = true,
    Key? key,
  }) {
    return AppButton._(
      text: text,
      type: _AppButtonType.butt,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isExpanded: isExpanded,
      textColor: textColor,
      backgroundColor: null,
      leading: leading,
      key: key,
    );
  }

  factory AppButton.outline({
    required String text,
    required VoidCallback onPressed,
    Widget? leading,
    bool isLoading = false,
    bool isDisabled = false,
    bool isExpanded = true,
    Color? textColor,
    Key? key,
  }) {
    return AppButton._(
      text: text,
      type: _AppButtonType.outline,
      onPressed: onPressed,
      isLoading: isLoading,
      isDisabled: isDisabled,
      isExpanded: isExpanded,
      textColor: textColor,
      backgroundColor: null,
      leading: leading,
      key: key,
    );
  }

  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isDisabled;
  final _AppButtonType type;
  final bool isExpanded;
  final Color? backgroundColor;
  final Color? textColor;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.mediumImpact();
          onPressed();
        },
        borderRadius: BorderRadius.circular(100),
        child: Ink(
          width: isExpanded ? double.infinity : null,
          decoration: BoxDecoration(
            color: type == _AppButtonType.fill
                ? backgroundColor ?? context.appColors.primary
                : Colors.transparent,
            borderRadius: BorderRadius.circular(100),
            border: type == _AppButtonType.outline
                ? Border.all(
                    color: textColor ?? context.appColors.primary,
                    width: 1.w,
                  )
                : null,
          ),
          padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 16.w),
          child: Center(
            child: isLoading
                ? CircularProgressIndicator(
                    color: context.appColors.surface,
                    constraints: BoxConstraints(maxHeight: 24, minHeight: 24),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leading != null) ...[leading!, 8.width],
                      Text(
                        text,
                        style: context.appText.s16.copyWith(
                          color:
                              textColor ??
                              (type == _AppButtonType.fill
                                  ? context.appColors.surface
                                  : context.appColors.primary),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
