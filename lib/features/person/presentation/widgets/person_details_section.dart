import 'package:flutter/material.dart';
import 'package:people_randomizer/design_system/extensions/padding_extension.dart';
import 'package:people_randomizer/design_system/theme/app_text_style_theme.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';

class PersonDetailsSection extends StatelessWidget {
  const PersonDetailsSection({
    required this.title,
    required this.children,
    super.key,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.appColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.appColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.appText.s16.bold.copyWith(
              color: context.appColors.primary,
            ),
          ).all(16),
          Divider(height: 1, color: context.appColors.divider),
          ...children,
        ],
      ),
    );
  }
}
