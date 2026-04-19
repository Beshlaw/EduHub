import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';

class ProfileSwitchButton extends StatelessWidget {
  const ProfileSwitchButton({
    super.key,
    required this.isActive,
    required this.text,
    required this.onTap,
  });
  final bool isActive;
  final String text;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          padding: EdgeInsets.symmetric(
            vertical: AppPadding.as10,
            horizontal: AppPadding.as20,
          ),
          decoration: BoxDecoration(
            color: isActive ? kPrimaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.as14),
          ),
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: context.textTheme.bodyMedium!.copyWith(
              color: isActive ? kWhite : kDescription,
            ),
          ),
        ),
      ),
    );
  }
}
