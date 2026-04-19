import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SignupIndicator extends StatelessWidget {
  const SignupIndicator({
    super.key,
    required this.steps,
    required this.currentPage,
  });
  final List<String> steps;
  final int currentPage;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppPadding.as8,
      runSpacing: AppPadding.as8,
      children: List.generate(
        steps.length,
        (index) => InkWell(
          onTap: () {
            context.signupNavigator.setPage(index);
          },
          child: SignupIndicatorItem(
            step: steps[index],
            number: index + 1,
            isActive: currentPage == index,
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
