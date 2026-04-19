import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LabelFormField extends StatelessWidget {
  const LabelFormField({
    super.key,
    required this.label,
    required this.formField,
  });
  final String label;
  final Widget formField;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppPadding.as16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.textTheme.bodyMedium!.copyWith(color: kBodyText),
          ),
          Gap(AppPadding.as8),
          formField,
        ],
      ),
    );
  }
}
