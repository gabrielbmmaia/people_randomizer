import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:people_randomizer/core/di/core_di.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';
import 'package:people_randomizer/design_system/widgets/app_confirm_dialog.dart';
import 'package:people_randomizer/design_system/widgets/app_empty_data.dart';
import 'package:people_randomizer/design_system/widgets/app_error_data.dart';
import 'package:people_randomizer/design_system/widgets/ds_app_bar.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/presentation/cubits/persistent/persistent_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/persistent/persistent_state.dart';
import 'package:people_randomizer/features/person/presentation/person_router.dart';
import 'package:people_randomizer/features/person/presentation/widgets/person_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PersistencePeoplePage extends StatelessWidget {
  const PersistencePeoplePage({super.key});

  static const routerName = 'persistence_people';
  static const routerPath = '/persistence_people';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PersistentCubit>(),
      child: _PersistencePeoplePage(),
    );
  }
}

class _PersistencePeoplePage extends StatelessWidget {
  const _PersistencePeoplePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DsAppBar(
        label: 'Pessoas Salvas',
        actions: [
          IconButton(
            onPressed: () {
              AppConfirmDialog.show(
                context,
                title: 'Deletar todas as pessoas',
                content:
                    'Tem certeza que deseja deletar todas as pessoas salvas?',
                onConfirm: () {
                  context.read<PersistentCubit>().deleteAllPeople();
                  context.pop();
                },
                onCancel: () => context.pop(),
              );
            },
            icon: Icon(Icons.delete_sweep, color: context.appColors.secondary),
          ),
        ],
      ),
      body: BlocBuilder<PersistentCubit, PersistentState>(
        builder: (context, state) {
          final displayList = switch (state) {
            PersistentSuccess(people: final people) => people,
            _ => List.generate(7, (index) => PersonEntity.fake()),
          };

          return switch (state) {
            PersistentError() => AppErrorData(title: state.message),
            PersistentEmpty() => AppEmptyData(),
            _ => Skeletonizer(
              enabled: state is PersistentLoading,
              child: ListView.separated(
                itemCount: displayList.length,
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 32.h),
                separatorBuilder: (context, index) => 16.height,
                itemBuilder: (context, index) {
                  final person = displayList[index];
                  return PersonCard(
                    person: person,
                    onDelete: () {
                      AppConfirmDialog.show(
                        context,
                        title: 'Deletar pessoa',
                        content:
                            'Tem certeza que deseja deletar ${person.name.fullName}?',
                        onConfirm: () {
                          context.read<PersistentCubit>().deletePerson(
                            uuid: person.login.uuid,
                          );
                          context.pop();
                        },
                        onCancel: () => context.pop(),
                      );
                    },
                    onTap: () {
                      PersonRouter.navigateToPersonDetailsPage(
                        context,
                        person: person,
                      );
                    },
                  );
                },
              ),
            ),
          };
        },
      ),
    );
  }
}
