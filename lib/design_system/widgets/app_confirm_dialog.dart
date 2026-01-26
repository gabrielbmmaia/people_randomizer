import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_text_style_theme.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';
import 'package:people_randomizer/design_system/widgets/app_button.dart';

class AppConfirmDialog extends StatelessWidget {
  const AppConfirmDialog({
    required this.title,
    required this.content,
    required this.onConfirm,
    required this.onCancel,
    super.key,
  });

  final String title;
  final String content;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  static void show(
    BuildContext context, {
    required String title,
    required String content,
    required VoidCallback onConfirm,
    required VoidCallback onCancel,
  }) {
    showDialog(
      context: context,
      builder: (context) => AppConfirmDialog(
        title: title,
        content: content,
        onConfirm: onConfirm,
        onCancel: onCancel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.appColors.background,
      title: Text(
        title,
        style: context.appText.s18.bold,
        textAlign: TextAlign.center,
      ),
      content: Text(
        content,
        style: context.appText.s16.copyWith(
          color: context.appColors.textVariant,
        ),
        textAlign: TextAlign.center,
      ),
      actionsAlignment: MainAxisAlignment.spaceEvenly,
      actions: [
        AppButton.fill(
          text: 'Confirmar',
          onPressed: () {
            HapticFeedback.heavyImpact();
            onConfirm();
          },
        ),
        10.height,
        AppButton.butt(
          text: 'Cancelar',
          onPressed: () {
            HapticFeedback.lightImpact();
            onCancel();
          },
        ),
      ],
    );
  }
}
