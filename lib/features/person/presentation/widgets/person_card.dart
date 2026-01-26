import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_randomizer/design_system/extensions/size_extension.dart';
import 'package:people_randomizer/design_system/theme/app_text_style_theme.dart';
import 'package:people_randomizer/design_system/theme/app_theme.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';

class PersonCard extends StatelessWidget {
  const PersonCard({
    required this.person,
    required this.onTap,
    this.onDelete,
    super.key,
  });

  final PersonEntity person;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: context.appColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.appColors.divider),
        ),
        child: InkWell(
          onTap: () {
            HapticFeedback.mediumImpact();
            onTap();
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Hero(
                  tag: 'person_${person.login.uuid}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      height: 60.h,
                      width: 60.w,
                      imageUrl: person.picture.thumbnail,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 60.h,
                        width: 60.w,
                        color: context.appColors.divider,
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 60.h,
                        width: 60.w,
                        color: context.appColors.divider,
                        child: Icon(
                          Icons.person,
                          color: context.appColors.textVariant,
                        ),
                      ),
                    ),
                  ),
                ),
                12.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        person.name.fullName,
                        style: context.appText.s16.bold,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      4.height,
                      Text(
                        person.email,
                        style: context.appText.s14.copyWith(
                          color: context.appColors.textVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (onDelete != null) ...[
                  8.width,
                  IconButton(
                    onPressed: () {
                      HapticFeedback.mediumImpact();
                      onDelete?.call();
                    },
                    icon: Icon(Icons.delete, color: context.appColors.error),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
