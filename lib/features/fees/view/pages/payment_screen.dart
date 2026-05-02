import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});
  static const String routeName = '/payment';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: kPrimaryColor),
        title: Text(
          context.text.PaySelectedFees,
          style: context.textTheme.titleLarge!.copyWith(color: kPrimaryColor),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(AppPadding.as24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.text.PayUnpaidFees,
              style: context.textTheme.titleLarge,
            ),
            Gap(AppPadding.as4),
            Text(
              context.text.PaySelectedFees,
              style: context.textTheme.displaySmall!.copyWith(
                color: kDescription,
              ),
            ),
            Expanded(child: ListView(children: [])),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.text.SelectedFees,
                      style: context.textTheme.displaySmall!.copyWith(
                        color: kDescription,
                      ),
                    ),
                    Text(
                      '${0} of ${0}',
                      style: context.textTheme.displaySmall!.copyWith(
                        color: kDescription,
                      ),
                    ),
                  ],
                ),
                Gap(AppPadding.as8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.text.TotalAmount,
                      style: context.textTheme.headlineLarge,
                    ),
                    Text(
                      '${0} ${context.text.EGP}',
                      style: context.textTheme.headlineLarge!.copyWith(
                        color: kPrimaryColor,
                      ),
                    ),
                  ],
                ),
                Gap(AppPadding.as32),
                ElevatedButton(
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.payment),
                      Gap(AppPadding.as6),
                      Text(
                        context.text.PaySelectedFees,
                        style: context.textTheme.bodyMedium!.copyWith(
                          color: kWhite,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: AppPadding.as16),
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppPadding.as16,
                      vertical: AppPadding.as12,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: kDescription),
                      borderRadius: BorderRadius.circular(AppRadius.as10),
                    ),
                    child: Center(
                      child: Text(
                        context.text.Cancel,
                        style: context.textTheme.bodyMedium!.copyWith(
                          color: kDescription,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
