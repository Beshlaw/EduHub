import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/widgets/container_big_shadow.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/constants/shadows.dart';
import 'package:edu_hub/features/profile/models/profile_response_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

class ProfilePictureContainer extends StatelessWidget {
  const ProfilePictureContainer({super.key, required this.data});
  final Data data;
  @override
  Widget build(BuildContext context) {
    return ContainerBigShadow(
      isStroked: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.text.ProfilePicture,
            style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
          ),
          Gap(AppHeights.as20),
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
                      size: AppHeights.as48,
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
                        size: AppHeights.as16,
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
                    '${kCapitalize(data.fname)} ${kCapitalize(data.lname)}',
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kBodyText,
                    ),
                  ),
                  Text(
                    '${context.text.NationalID}: ${data.nationalId}',
                    style: context.textTheme.labelSmall!.copyWith(
                      color: kDescription,
                    ),
                  ),
                  Text(
                    '${context.text.StudentID}: ${data.username}',
                    style: context.textTheme.labelSmall!.copyWith(
                      color: kDescription,
                    ),
                  ),
                  Text(
                    data.faculty.toUpperCase(),
                    style: context.textTheme.labelSmall!.copyWith(
                      color: kDescription,
                    ),
                  ),

                  Text(
                    data.department.toUpperCase(),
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
