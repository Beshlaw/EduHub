import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/fees/viewmodel/payment/payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class RadioPaymentMethodButton extends StatelessWidget {
  const RadioPaymentMethodButton({
    super.key,
    required this.isActive,
    required this.onTap,
    required this.state,
    required this.index,
  });
  final bool isActive;
  final void Function() onTap;
  final PaymentMethodSelect state;
  final int index;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        margin: EdgeInsets.symmetric(vertical: AppPadding.as8),
        padding: EdgeInsets.all(AppPadding.as16),
        decoration: BoxDecoration(
          border: Border.all(color: isActive ? kPrimaryColor : kLightGray),
          borderRadius: BorderRadius.circular(AppRadius.as12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(AppPadding.as10),
                  decoration: BoxDecoration(
                    color: kLightGray,
                    borderRadius: BorderRadius.circular(AppRadius.as8),
                  ),
                  child: Icon(
                    Icons.store_mall_directory_outlined,
                    color: kBodyText,
                  ),
                ),
                Gap(AppPadding.as16),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      state.paymentMethods[index].title,
                      style: context.textTheme.bodyMedium,
                    ),
                    Text(
                      state.paymentMethods[index].subtitle,
                      style: context.textTheme.displaySmall!.copyWith(
                        color: kDescription,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Radio(
              value: state.paymentMethods[index].title,
              activeColor: kPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
