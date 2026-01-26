import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:people_randomizer/core/di/core_di.dart';
import 'package:people_randomizer/design_system/extensions/context_extension.dart';
import 'package:people_randomizer/design_system/extensions/padding_extension.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';
import 'package:people_randomizer/design_system/widgets/app_confirm_dialog.dart';
import 'package:people_randomizer/design_system/widgets/app_snack_bar.dart';
import 'package:people_randomizer/design_system/widgets/ds_app_bar.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/presentation/cubits/details/details_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/details/details_state.dart';
import 'package:people_randomizer/features/person/presentation/extension/person_date_format_extension.dart';
import 'package:people_randomizer/features/person/presentation/widgets/person_details_section.dart';
import 'package:people_randomizer/features/person/presentation/widgets/person_info_row.dart';
import 'package:people_randomizer/features/person/presentation/widgets/person_profile_header.dart';

class PersonDetailsPage extends StatelessWidget {
  const PersonDetailsPage({required this.person, super.key});

  final PersonEntity person;

  static const routerPath = '/details';
  static const routerName = 'details';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<DetailsCubit>()..watchPersonExists(uuid: person.login.uuid),
      child: _PersonDetailsPage(person: person),
    );
  }
}

class _PersonDetailsPage extends StatelessWidget {
  const _PersonDetailsPage({required this.person});

  final PersonEntity person;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DsAppBar(
        label: person.name.fullName,
        actions: [
          BlocBuilder<DetailsCubit, DetailsState>(
            builder: (context, state) {
              if (state is DetailsLoaded) {
                final isSaved = state.isSaved;
                return IconButton(
                  onPressed: () {
                    isSaved
                        ? AppConfirmDialog.show(
                            context,
                            title: 'Deletar pessoa',
                            content:
                                'Tem certeza que deseja deletar ${person.name.fullName}?',
                            onConfirm: () {
                              context.read<DetailsCubit>().togglePerson(
                                person: person,
                              );
                              context.pop();
                            },
                            onCancel: () => context.pop(),
                          )
                        : context.read<DetailsCubit>().togglePerson(
                            person: person,
                          );
                  },
                  icon: Icon(
                    isSaved ? Icons.delete : Icons.add,
                    color: isSaved
                        ? context.appColors.error
                        : context.appColors.primary,
                  ),
                );
              }
              return SizedBox(
                height: 18.h,
                width: 18.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: context.appColors.primary,
                ),
              );
            },
          ),
        ],
      ),
      body: BlocListener<DetailsCubit, DetailsState>(
        listener: (context, state) {
          if (state case DetailsLoaded(:final message, :final errorMessage)) {
            if (message != null) {
              context.showSnackBar(text: message, type: SnackBarType.success);
            } else if (errorMessage != null) {
              context.showSnackBar(
                text: errorMessage,
                type: SnackBarType.error,
              );
            }
          }
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PersonProfileHeader(person: person),
              16.height,
              PersonDetailsSection(
                title: 'Informações Pessoais',
                children: [
                  PersonInfoRow(
                    icon: Icons.person,
                    label: 'Nome Completo',
                    value: person.name.fullName,
                  ),
                  PersonInfoRow(
                    icon: Icons.wc,
                    label: 'Gênero',
                    value: person.gender == 'male' ? 'Masculino' : 'Feminino',
                  ),
                  PersonInfoRow(
                    icon: Icons.cake,
                    label: 'Data de Nascimento',
                    value: '${person.birthDateBr} (${person.dob.age} anos)',
                  ),
                  PersonInfoRow(
                    icon: Icons.flag,
                    label: 'Nacionalidade',
                    value: person.nat,
                  ),
                ],
              ),
              16.height,
              PersonDetailsSection(
                title: 'Contato',
                children: [
                  PersonInfoRow(
                    icon: Icons.email,
                    label: 'Email',
                    value: person.email,
                  ),
                  PersonInfoRow(
                    icon: Icons.phone,
                    label: 'Telefone',
                    value: person.phone,
                  ),
                  PersonInfoRow(
                    icon: Icons.phone_android,
                    label: 'Celular',
                    value: person.cell,
                  ),
                ],
              ),
              16.height,
              PersonDetailsSection(
                title: 'Localização',
                children: [
                  if (person.location.street != null)
                    PersonInfoRow(
                      icon: Icons.home,
                      label: 'Endereço',
                      value:
                          '${person.location.street!.name}, ${person.location.street!.number}',
                    ),
                  PersonInfoRow(
                    icon: Icons.location_city,
                    label: 'Cidade',
                    value: person.location.city,
                  ),
                  PersonInfoRow(
                    icon: Icons.map,
                    label: 'Estado',
                    value: person.location.state,
                  ),
                  PersonInfoRow(
                    icon: Icons.public,
                    label: 'País',
                    value: person.location.country,
                  ),
                  PersonInfoRow(
                    icon: Icons.markunread_mailbox,
                    label: 'CEP',
                    value: person.location.postcode,
                  ),
                  if (person.location.coordinates != null)
                    PersonInfoRow(
                      icon: Icons.location_on,
                      label: 'Coordenadas',
                      value:
                          '${person.location.coordinates!.latitude}, ${person.location.coordinates!.longitude}',
                    ),
                ],
              ),
              16.height,
              PersonDetailsSection(
                title: 'Informações de Login',
                children: [
                  PersonInfoRow(
                    icon: Icons.account_circle,
                    label: 'Username',
                    value: person.login.username,
                  ),
                  PersonInfoRow(
                    icon: Icons.fingerprint,
                    label: 'UUID',
                    value: person.login.uuid,
                  ),
                ],
              ),
              16.height,
              if (person.idInfo.name.isNotEmpty)
                PersonDetailsSection(
                  title: 'Documento',
                  children: [
                    PersonInfoRow(
                      icon: Icons.badge,
                      label: person.idInfo.name,
                      value: person.idInfo.value ?? 'N/A',
                    ),
                  ],
                ),
              16.height,
              PersonDetailsSection(
                title: 'Registro',
                children: [
                  PersonInfoRow(
                    icon: Icons.calendar_today,
                    label: 'Data de Registro',
                    value: person.registeredDateBr,
                  ),
                ],
              ),
              32.height,
            ],
          ).all(16),
        ),
      ),
    );
  }
}
