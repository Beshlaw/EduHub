import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/fees/view/widgets/payment_fawry_selected_body.dart';
import 'package:edu_hub/features/fees/view/widgets/payment_fees_select_body.dart';
import 'package:edu_hub/features/fees/view/widgets/payment_method_select_body.dart';
import 'package:edu_hub/features/fees/viewmodel/payment/payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});
  static const String routeName = '/payment';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.read<PaymentCubit>().screenChangerBackward() == null
                ? null
                : Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: kPrimaryColor),
        ),
        title: Text(
          context.text.PaySelectedFees,
          style: context.textTheme.titleLarge!.copyWith(color: kPrimaryColor),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(AppPadding.as24),
        child: BlocBuilder<PaymentCubit, PaymentState>(
          builder: (context, state) {
            if (state is PaymentFeesSelect) {
              return PaymentFeesSelectBody(
                onPressed: () {
                  if (context.read<PaymentCubit>().selectedFees.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(context.text.SelectAtLeastOneFee)),
                    );
                  } else {
                    context.read<PaymentCubit>().screenChangerForward();
                  }
                },
              );
            } else if (state is PaymentMethodSelect) {
              return PaymentMethodSelectBody(
                onPressed: () {
                  context.read<PaymentCubit>().screenChangerForward();
                },
              );
            } else if (state is PaymentFawrySelected) {
              return PaymentFawrySelectedBody(
                code: state.code,
                onPressed: () {
                  context.read<PaymentCubit>().regenerateFawryCode();
                },
              );
            } else {
              return Center(child: Text('Invalid State'));
            }
          },
        ),
      ),
    );
  }
}
