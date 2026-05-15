import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/auth/viewmodel/signup/cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignupIndicator extends StatelessWidget {
  const SignupIndicator({super.key, required this.steps});
  final List<String> steps;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppPadding.as8,
      runSpacing: AppPadding.as8,
      children: List.generate(
        steps.length,
        (index) => GestureDetector(
          onTap: () {
            context.read<SignUpCubit>().toggleChange(steps[index]);
          },
          child: SignupIndicatorItem(
            step: steps[index],
            number: index + 1,
            isActive:
                context.read<SignUpCubit>().state.runtimeType ==
                (index == 0
                    ? SignUpPersonal
                    : index == 1
                    ? SignUpGuardian
                    : SignUpCredentials),
          ),
        ),
      ),
    );
  }
}

class SignupIndicatorItem extends StatelessWidget {
  const SignupIndicatorItem({
    super.key,
    required this.step,
    required this.number,
    required this.isActive,
  });
  final int number;
  final String step;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 300),
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.as10,
            vertical: AppPadding.as4,
          ),
          decoration: BoxDecoration(
            color: isActive ? kPrimaryColor : kDescription,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            number.toString(),
            style: context.textTheme.displayMedium!.copyWith(color: kWhite),
          ),
        ),
        Gap(AppWidths.as6),
        Text(
          step,
          style: context.textTheme.bodyMedium!.copyWith(
            color: isActive ? kPrimaryColor : kDescription,
          ),
        ),
      ],
    );
  }
}
