import 'package:edu_hub/presentation/profile/widgets/profile_switch_button.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfilePageSelectors extends StatelessWidget {
  const ProfilePageSelectors({
    super.key,
    required this.activePage,
    required this.onTap1,
    required this.onTap2,
  });
  final int activePage;
  final void Function() onTap1;
  final void Function() onTap2;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: AppPadding.as24,
        horizontal: AppPadding.as40,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as12,
        vertical: AppPadding.as8,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.as16),
        border: Border.all(color: kPrimaryColor),
      ),
      child: Row(
        children: [
          ProfileSwitchButton(
            isActive: activePage == 0,
            text: context.text.PersonalInformation,
            onTap: onTap1,
          ),
          Gap(AppWidths.as8),
          ProfileSwitchButton(
            isActive: activePage == 1,
            text: context.text.PasswordSettings,
            onTap: onTap2,
          ),
        ],
      ),
    );
  }
}
