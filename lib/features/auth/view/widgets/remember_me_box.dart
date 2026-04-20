import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';

class RememberMeBox extends StatelessWidget {
  const RememberMeBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: false,
          onChanged: (value) {},
          activeColor: kPrimaryColor,
        ),
        Text(
          context.text.Rememberme,
          style: context.textTheme.labelSmall!.copyWith(color: kDescription),
        ),
      ],
    );
  }
}
