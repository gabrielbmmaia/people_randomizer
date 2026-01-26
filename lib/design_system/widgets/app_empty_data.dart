import 'package:flutter/material.dart';
import 'package:people_randomizer/design_system/extensions/padding_extension.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';

import '../theme/app_theme.dart';

class AppEmptyData extends StatelessWidget {
  final String? title;
  final String? description;
  final IconData? icon;

  const AppEmptyData({this.title, this.description, this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon ?? Icons.inbox_outlined,
            size: 80,
            color: context.appColors.textVariant.withValues(alpha: 0.3),
          ),
          24.height,
          Text(
            title ?? 'Nenhum item encontrado',
            style: context.appText.s18.copyWith(
              fontWeight: FontWeight.w600,
              color: context.appColors.textVariant,
            ),
            textAlign: TextAlign.center,
          ),
          if (description != null) ...[
            12.height,
            Text(
              description!,
              style: context.appText.s14.copyWith(
                color: context.appColors.textVariant.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ).all(16),
    );
  }
}
