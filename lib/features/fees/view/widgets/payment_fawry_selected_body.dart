import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PaymentFawrySelectedBody extends StatelessWidget {
  const PaymentFawrySelectedBody({
    super.key,
    required this.code,
    required this.onPressed,
  });

  final String code;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(code, style: context.textTheme.headlineLarge),
          Gap(AppPadding.as16),
          ElevatedButton(
            onPressed: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.replay_outlined),
                Gap(AppPadding.as6),
                Text(
                  context.text.RegenerateCode,
                  style: context.textTheme.bodyMedium!.copyWith(color: kWhite),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
