import 'package:flutter/material.dart';
import 'package:people_randomizer/design_system/extensions/padding_extension.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import '../theme/app_theme.dart';

enum SnackBarType { success, error, info }

class AppSnackBar extends StatelessWidget {
  final String text;
  final SnackBarType type;
  final Duration duration;

  const AppSnackBar({
    required this.text,
    required this.type,
    required this.duration,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final (backgroundColor, icon, iconColor) = switch (type) {
      SnackBarType.success => (
        context.appColors.success.withValues(alpha: 0.1),
        Icons.check_circle,
        context.appColors.success,
      ),
      SnackBarType.error => (
        context.appColors.error.withValues(alpha: 0.1),
        Icons.error,
        context.appColors.error,
      ),
      SnackBarType.info => (
        context.appColors.background,
        Icons.info,
        context.appColors.primary,
      ),
    };

    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: iconColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor),
              12.width,
              Expanded(child: Text(text, style: context.appText.s14)),
            ],
          ).all(16),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 1.0, end: 0.0),
            duration: duration,
            builder: (context, value, _) {
              return LinearProgressIndicator(
                value: value,
                backgroundColor: Colors.transparent,
                color: iconColor,
                minHeight: 4,
              );
            },
          ),
        ],
      ),
    );
  }
}
