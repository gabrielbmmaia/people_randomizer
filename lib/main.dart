import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_randomizer/core/di/core_di.dart';
import 'package:people_randomizer/core/extensions/device_extension.dart';
import 'package:people_randomizer/core/router/app_router.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'design_system/theme/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CoreDI.inject();
  runApp(const AppWidget());
}

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = sl<ThemeController>();
    final designSize = context.isTablet
        ? const Size(744, 1133)
        : const Size(390, 844);

    return ListenableBuilder(
      listenable: themeController,
      builder: (context, child) {
        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          enableScaleText: () => true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              routerConfig: AppRouter.appRouter,
              debugShowCheckedModeBanner: kDebugMode,
              themeMode: themeController.themeMode,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              builder: (context, child) {
                return SkeletonizerConfig(
                  data: SkeletonizerConfigData(
                    effect: ShimmerEffect(
                      baseColor: context.appColors.shimmerBase,
                      highlightColor: context.appColors.shimmerHighlight,
                      duration: const Duration(milliseconds: 1500),
                    ),
                    justifyMultiLineText: true,
                  ),
                  child: child!,
                );
              },
            );
          },
        );
      },
    );
  }
}
