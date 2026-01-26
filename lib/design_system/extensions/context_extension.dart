import 'package:flutter/material.dart';
import 'package:people_randomizer/design_system/widgets/app_snack_bar.dart';

extension CustomContextExtension on BuildContext {
  void showSnackBar({
    required String text,
    SnackBarType type = SnackBarType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final messenger = ScaffoldMessenger.of(this);
    messenger.hideCurrentSnackBar();
    final snackBar = SnackBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      padding: EdgeInsets.zero,
      behavior: SnackBarBehavior.floating,
      duration: duration,
      content: AppSnackBar(text: text, type: type, duration: duration),
    );
    messenger.showSnackBar(snackBar);
  }
}
