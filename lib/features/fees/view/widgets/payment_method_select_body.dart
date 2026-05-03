import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PaymentMethodSelectBody extends StatelessWidget {
  const PaymentMethodSelectBody({super.key, required this.onPressed});

  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: ListView(children: [])),
        Gap(AppPadding.as40),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.text.TotalFees,
              style: context.textTheme.titleLarge!.copyWith(
                color: kPrimaryColor,
              ),
            ),
            Text(
              '${0} ${context.text.EGP}',
              style: context.textTheme.bodyMedium,
            ),
          ],
        ),
        Gap(AppPadding.as40),
        ElevatedButton(
          onPressed: onPressed,
          child: Text(
            context.text.Pay,
            style: context.textTheme.bodyMedium!.copyWith(color: kWhite),
          ),
        ),
      ],
    );
  }
}
