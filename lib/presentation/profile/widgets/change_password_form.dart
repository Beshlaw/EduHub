import 'package:edu_hub/presentation/login/widgets/label_form_field.dart';
import 'package:edu_hub/presentation/login/widgets/password_text_form_field.dart';
import 'package:edu_hub/presentation/profile/widgets/container_big_shadow.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerBigShadow(
      isStrocked: true,
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.text.ChangePassword,
              style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
            ),
            Gap(AppHights.as32),
            LabelFormField(
              label: context.text.CurrentPassword,
              formField: PasswordTextFormField(
                hintText: context.text.Entercurrentpassword,
              ),
            ),
            LabelFormField(
              label: context.text.NewPassword,
              formField: PasswordTextFormField(
                hintText: context.text.Enternewpassword,
              ),
            ),
            LabelFormField(
              label: context.text.ConfirmNewPassword,
              formField: PasswordTextFormField(
                hintText: context.text.Reenteryournewpassword,
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.lock),
                  Gap(AppWidths.as8),
                  Text(
                    context.text.SaveChanges,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kWhite,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
