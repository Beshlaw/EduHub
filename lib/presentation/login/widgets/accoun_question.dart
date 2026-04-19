import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';

class AccountQuestion extends StatelessWidget {
  const AccountQuestion({
    super.key,
    required this.question,
    required this.answer,
    required this.onPressed,
    this.isCentered,
  });
  final String question;
  final String answer;
  final void Function() onPressed;
  final bool? isCentered;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isCentered ?? false
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        Text(
          question,
          style: context.textTheme.labelSmall!.copyWith(color: kDescription),
        ),
        TextButton(
          onPressed: onPressed,
          child: Text(
            answer,
            style: context.textTheme.labelLarge!.copyWith(color: kPrimaryColor),
          ),
        ),
      ],
    );
  }
}
