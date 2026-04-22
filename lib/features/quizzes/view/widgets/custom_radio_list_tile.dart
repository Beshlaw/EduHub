import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';

class CustomRadioListTile extends StatelessWidget {
  const CustomRadioListTile({super.key, required this.value});
  final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppPadding.as10),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as16,
        vertical: AppPadding.as8,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.as14),
        border: Border.all(color: kGrey, width: 1.24),
      ),
      child: RadioListTile<String>(
        tileColor: kLightBlue,
        activeColor: kPrimaryColor,
        value: value,
        title: Text(value, style: context.textTheme.bodyMedium),
      ),
    );
  }
}
