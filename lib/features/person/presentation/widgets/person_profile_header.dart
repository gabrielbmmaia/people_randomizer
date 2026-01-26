import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_text_style_theme.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

class PersonProfileHeader extends StatelessWidget {
  const PersonProfileHeader({required this.person, super.key});

  final PersonEntity person;

  @override
  Widget build(BuildContext context) {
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
                  width: 120.w,
                  height: 120.h,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: 120.w,
                    height: 120.h,
                    color: context.appColors.surface,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 120.w,
                    height: 120.h,
                    color: context.appColors.surface,
                    child: Icon(
                      Icons.person,
                      size: 60.r,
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
            style: context.appText.s20.bold.copyWith(
              color: context.appColors.surface,
            ),
          ),
          8.height,
          Text(
            person.email,
            style: context.appText.s14.copyWith(
              color: context.appColors.surface,
            ),
          ),
          24.height,
        ],
      ),
    );
  }
}
