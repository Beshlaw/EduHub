import 'package:edu_hub/presentation/profile/widgets/container_big_shadow.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/shadows.dart';
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

class ProfilePictureContainer extends StatelessWidget {
  const ProfilePictureContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerBigShadow(
      isStrocked: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.text.ProfilePicture,
            style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
          ),
          Gap(AppHights.as20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(AppPadding.as24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.as16),
                      color: kTitleBackground,
                      boxShadow: kBigShadow,
                    ),
                    child: Icon(
                      CupertinoIcons.person,
                      size: AppHights.as48,
                      color: kDescription,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(AppPadding.as8),
                      decoration: BoxDecoration(
                        color: kPrimaryColor,

                        borderRadius: BorderRadius.circular(AppRadius.as14),
                      ),
                      child: Icon(
                        CupertinoIcons.camera,
                        size: AppHights.as16,
                        color: kWhite,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(AppWidths.as16),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'data',
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kBodyText,
                    ),
                  ),
                  Text(
                    '${context.text.NationalID}: 123456789',
                    style: context.textTheme.labelSmall!.copyWith(
                      color: kDescription,
                    ),
                  ),
                  Text(
                    '${context.text.StudentID}: 123456789',
                    style: context.textTheme.labelSmall!.copyWith(
                      color: kDescription,
                    ),
                  ),
                  Text(
                    'data',
                    style: context.textTheme.labelSmall!.copyWith(
                      color: kDescription,
                    ),
                  ),

                  Text(
                    'data',
                    style: context.textTheme.labelSmall!.copyWith(
                      color: kDescription,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
