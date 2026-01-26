import 'package:flutter/material.dart';
import 'package:people_randomizer/design_system/extensions/padding_extension.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';

import '../theme/app_theme.dart';

class AppErrorData extends StatelessWidget {
  final String? title;
  final String? description;
  final IconData? icon;
  final VoidCallback? onRetry;
  final String? retryButtonText;

  const AppErrorData({
    this.title,
    this.description,
    this.icon,
    this.onRetry,
    this.retryButtonText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon ?? Icons.error_outline,
            size: 80,
            color: context.appColors.error,
          ),
          24.height,
          Text(
            title ?? 'Algo deu errado',
            style: context.appText.s18.copyWith(
              fontWeight: FontWeight.w600,
              color: context.appColors.textVariant,
            ),
            textAlign: TextAlign.center,
          ),
          12.height,
          Text(
            description ??
                'Ocorreu um erro inesperado. Por favor, tente novamente.',
            style: context.appText.s14.copyWith(
              color: context.appColors.textVariant.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            32.height,
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(retryButtonText ?? 'Tentar novamente'),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.appColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ],
      ).all(16),
    );
  }
}
