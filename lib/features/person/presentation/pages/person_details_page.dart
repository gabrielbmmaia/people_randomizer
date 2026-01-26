import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:people_randomizer/core/di/core_di.dart';
import 'package:people_randomizer/design_system/extensions/context_extension.dart';
import 'package:people_randomizer/design_system/extensions/padding_extension.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';
import 'package:people_randomizer/design_system/widgets/app_confirm_dialog.dart';
import 'package:people_randomizer/design_system/widgets/app_snack_bar.dart'
    show SnackBarType;
import 'package:people_randomizer/design_system/widgets/ds_app_bar.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/presentation/cubits/details/details_cubit.dart';
import 'package:people_randomizer/features/person/presentation/cubits/details/details_state.dart';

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
                return IconButton(
                  onPressed: () {
                    AppConfirmDialog.show(
                      context,
                      title: 'Deletar pessoa',
                      content:
                          'Tem certeza que deseja deletar ${person.name.first}?',
                      onConfirm: () {
                        context.read<DetailsCubit>().togglePerson(
                          person: person,
                        );
                        context.pop();
                      },
                      onCancel: () => context.pop(),
                    );
                  },
                  icon: Icon(Icons.delete, color: context.appColors.error),
                );
              }
              return const SizedBox.shrink();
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
              _buildProfileHeader(context),
              16.height,
              _buildSection(
                context,
                title: 'Informações Pessoais',
                children: [
                  _buildInfoRow(
                    context,
                    icon: Icons.person,
                    label: 'Nome Completo',
                    value: person.name.fullName,
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.wc,
                    label: 'Gênero',
                    value: person.gender == 'male' ? 'Masculino' : 'Feminino',
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.cake,
                    label: 'Data de Nascimento',
                    value: '${person.dob.date} (${person.dob.age} anos)',
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.flag,
                    label: 'Nacionalidade',
                    value: person.nat,
                  ),
                ],
              ),

              16.height,

              // Contact Information
              _buildSection(
                context,
                title: 'Contato',
                children: [
                  _buildInfoRow(
                    context,
                    icon: Icons.email,
                    label: 'Email',
                    value: person.email,
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.phone,
                    label: 'Telefone',
                    value: person.phone,
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.phone_android,
                    label: 'Celular',
                    value: person.cell,
                  ),
                ],
              ),

              16.height,

              // Location Information
              _buildSection(
                context,
                title: 'Localização',
                children: [
                  if (person.location.street != null)
                    _buildInfoRow(
                      context,
                      icon: Icons.home,
                      label: 'Endereço',
                      value:
                          '${person.location.street!.name}, ${person.location.street!.number}',
                    ),
                  _buildInfoRow(
                    context,
                    icon: Icons.location_city,
                    label: 'Cidade',
                    value: person.location.city,
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.map,
                    label: 'Estado',
                    value: person.location.state,
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.public,
                    label: 'País',
                    value: person.location.country,
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.markunread_mailbox,
                    label: 'CEP',
                    value: person.location.postcode,
                  ),
                  if (person.location.coordinates != null)
                    _buildInfoRow(
                      context,
                      icon: Icons.location_on,
                      label: 'Coordenadas',
                      value:
                          '${person.location.coordinates!.latitude}, ${person.location.coordinates!.longitude}',
                    ),
                ],
              ),

              16.height,

              // Login Information
              _buildSection(
                context,
                title: 'Informações de Login',
                children: [
                  _buildInfoRow(
                    context,
                    icon: Icons.account_circle,
                    label: 'Username',
                    value: person.login.username,
                  ),
                  _buildInfoRow(
                    context,
                    icon: Icons.fingerprint,
                    label: 'UUID',
                    value: person.login.uuid,
                  ),
                ],
              ),

              16.height,

              // ID Information
              if (person.idInfo.name.isNotEmpty)
                _buildSection(
                  context,
                  title: 'Documento',
                  children: [
                    _buildInfoRow(
                      context,
                      icon: Icons.badge,
                      label: person.idInfo.name,
                      value: person.idInfo.value ?? 'N/A',
                    ),
                  ],
                ),

              16.height,

              // Registration Information
              _buildSection(
                context,
                title: 'Registro',
                children: [
                  _buildInfoRow(
                    context,
                    icon: Icons.calendar_today,
                    label: 'Data de Registro',
                    value: person.registered.date,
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

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.appColors.primary,
            context.appColors.primary.withValues(alpha: 0.7),
          ],
        ),
      ),
      child: Column(
        children: [
          24.height,
          Hero(
            tag: 'person_${person.login.uuid}',
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: person.picture.large,
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: 120,
                    height: 120,
                    color: context.appColors.surface,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 120,
                    height: 120,
                    color: context.appColors.surface,
                    child: Icon(
                      Icons.person,
                      size: 60,
                      color: context.appColors.textVariant,
                    ),
                  ),
                ),
              ),
            ),
          ),
          16.height,
          Text(
            person.name.fullName,
            style: context.appText.s20.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          8.height,
          Text(
            person.email,
            style: context.appText.s14.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          24.height,
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: context.appColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.appColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: context.appText.s16.copyWith(
                fontWeight: FontWeight.bold,
                color: context.appColors.primary,
              ),
            ),
          ),
          Divider(height: 1, color: context.appColors.divider),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.appColors.divider.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: context.appColors.primary.withValues(alpha: 0.7),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: context.appText.s12.copyWith(
                    color: context.appColors.textVariant.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                4.height,
                Text(
                  value,
                  style: context.appText.s14.copyWith(
                    color: context.appColors.text,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
