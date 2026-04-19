import 'package:edu_hub/core/helpers.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key, required this.onTap});
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppPadding.as12),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Transform.flip(
              flipX: kLocale == kEngLocale,
              child: Icon(Icons.logout, size: AppHights.as24, color: kError),
            ),
            Gap(AppWidths.as16),
            Text(
              context.text.LogOut,
              style: context.textTheme.bodyMedium!.copyWith(color: kError),
            ),
          ],
        ),
      ),
    );
  }
}
