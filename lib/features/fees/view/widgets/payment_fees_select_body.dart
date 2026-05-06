import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/fees/viewmodel/payment/payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class PaymentFeesSelectBody extends StatelessWidget {
  const PaymentFeesSelectBody({super.key, required this.onPressed});

  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.text.PayUnpaidFees, style: context.textTheme.titleLarge),
        Gap(AppPadding.as4),
        Text(
          context.text.PaySelectedFees,
          style: context.textTheme.displaySmall!.copyWith(color: kDescription),
        ),
        BlocBuilder<PaymentCubit, PaymentState>(
          builder: (context, state) {
            final currentstate = state as PaymentFeesSelect;
            final currentSelectedFees = context
                .read<PaymentCubit>()
                .selectedFees;
            return Expanded(
              child: ListView(
                children: List.generate(
                  currentstate.fees.length,
                  (index) => FeesCheckBox(
                    isActive: currentSelectedFees.contains(
                      currentstate.fees[index].id,
                    ),
                    onTap: () {
                      currentSelectedFees.contains(currentstate.fees[index].id)
                          ? context.read<PaymentCubit>().removeFees(
                              currentstate.fees[index],
                            )
                          : context.read<PaymentCubit>().addFees(
                              currentstate.fees[index],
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
                BlocBuilder<PaymentCubit, PaymentState>(
                  builder: (context, state) {
                    final currentstate = state as PaymentFeesSelect;

                    return Text(
                      '${currentstate.selectedFees} of ${currentstate.fees.length}',
                      style: context.textTheme.displaySmall!.copyWith(
                        color: kDescription,
                      ),
                    );
                  },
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
                BlocBuilder<PaymentCubit, PaymentState>(
                  builder: (context, state) {
                    final currentstate = state as PaymentFeesSelect;

                    return Text(
                      '${currentstate.totalFees} ${context.text.EGP}',
                      style: context.textTheme.headlineLarge!.copyWith(
                        color: kPrimaryColor,
                      ),
                    );
                  },
                ),
              ],
            ),
            Gap(AppPadding.as32),
            ElevatedButton(
              onPressed: onPressed,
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
    );
  }
}

class FeesCheckBox extends StatelessWidget {
  const FeesCheckBox({
    super.key,
    required this.isActive,
    required this.onTap,
    required this.state,
    required this.index,
  });
  final bool isActive;
  final void Function() onTap;
  final PaymentFeesSelect state;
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
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      state.fees[index].title,
                      style: context.textTheme.bodyMedium,
                    ),
                    Text(
                      state.fees[index].year,
                      style: context.textTheme.displaySmall!.copyWith(
                        color: kDescription,
                      ),
                    ),
                    Gap(AppPadding.as2),
                    Text(
                      '${state.fees[index].amount} ${context.text.EGP}',
                      style: context.textTheme.headlineLarge!.copyWith(
                        color: kPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            Checkbox(
              value: isActive,
              onChanged: (_) {
                onTap();
              },
            ),
          ],
        ),
      ),
    );
  }
}
