import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/fees/view/widgets/radio_payment_method_button.dart';
import 'package:edu_hub/features/fees/viewmodel/payment/payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class PaymentMethodSelectBody extends StatelessWidget {
  const PaymentMethodSelectBody({super.key, required this.onPressed});

  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              BlocBuilder<PaymentCubit, PaymentState>(
                builder: (context, state) {
                  PaymentMethodSelect currentstate =
                      state as PaymentMethodSelect;
                  return RadioGroup(
                    onChanged: (value) {
                      context.read<PaymentCubit>().selectPaymentMethod(value!);
                    },
                    groupValue: currentstate.selectedPaymentMethod,
                    child: Column(
                      children: List.generate(
                        currentstate.paymentMethods.length,
                        (index) => RadioPaymentMethodButton(
                          isActive:
                              currentstate.selectedPaymentMethod ==
                              currentstate.paymentMethods[index].title,
                          onTap: () {
                            context.read<PaymentCubit>().selectPaymentMethod(
                              currentstate.paymentMethods[index].title,
                            );
                          },
                          state: currentstate,
                          index: index,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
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
            BlocBuilder<PaymentCubit, PaymentState>(
              builder: (context, state) {
                PaymentMethodSelect currentstate = state as PaymentMethodSelect;
                return Text(
                  '${currentstate.totalFees} ${context.text.EGP}',
                  style: context.textTheme.bodyMedium,
                );
              },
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
