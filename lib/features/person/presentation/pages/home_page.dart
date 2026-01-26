import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_randomizer/core/di/core_di.dart';
import 'package:people_randomizer/core/router/app_router.dart';
import 'package:people_randomizer/design_system/extensions/context_extension.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';
import 'package:people_randomizer/design_system/widgets/app_empty_data.dart';
import 'package:people_randomizer/design_system/widgets/app_snack_bar.dart';
import 'package:people_randomizer/design_system/widgets/ds_app_bar.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/presentation/cubits/home/home_cubit.dart';
import 'package:people_randomizer/features/person/presentation/person_router.dart';
import 'package:people_randomizer/features/person/presentation/widgets/person_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../cubits/home/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const routerName = 'home';
  static const routerPath = '/';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => sl<HomeCubit>(), child: _HomeView());
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView>
    with SingleTickerProviderStateMixin, RouteAware, WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    context.read<HomeCubit>().startTicker(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    context.read<HomeCubit>().pauseTicker();
    super.dispose();
  }

  @override
  void didPushNext() {
    context.read<HomeCubit>().pauseTicker();
  }

  @override
  void didPopNext() {
    context.read<HomeCubit>().resumeTicker();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      context.read<HomeCubit>().pauseTicker();
    } else if (state == AppLifecycleState.resumed) {
      context.read<HomeCubit>().resumeTicker();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DsAppBar(
        label: 'People Randomizer',
        actions: [
          IconButton(
            onPressed: () {
              HapticFeedback.mediumImpact();
              PersonRouter.navigateToPersistencePeoplePage(context);
            },
            icon: Icon(
              Icons.people,
              size: 30.r,
              color: context.appColors.secondary,
            ),
          ),
        ],
      ),
      body: BlocListener<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state is HomeError) {
            context.showSnackBar(type: SnackBarType.error, text: state.message);
          }
        },
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            final isLoading = state is HomeLoading || state is HomeInitial;
            final displayList = switch (state) {
              HomeSuccess(:final people) => people,
              HomeError(:final people) => people,
              HomeLoading(:final people) => people,
              _ => List.generate(7, (index) => PersonEntity.fake()),
            };

            if (displayList.isEmpty) {
              return AppEmptyData();
            }

            return Skeletonizer(
              enabled: isLoading,
              child: ListView.separated(
                itemCount: displayList.length,
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 32.h),
                separatorBuilder: (context, index) => 16.height,
                itemBuilder: (context, index) {
                  final person = displayList[index];
                  return PersonCard(
                    person: person,
                    onTap: () {
                      PersonRouter.navigateToPersonDetailsPage(
                        context,
                        person: person,
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
