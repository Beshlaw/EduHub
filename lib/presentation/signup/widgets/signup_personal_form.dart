import 'package:edu_hub/presentation/login/widgets/label_form_field.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SignupPersonalForm extends StatelessWidget {
  const SignupPersonalForm({super.key});
  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.text.CreateAccount,
            style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
          ),
          Gap(AppHights.as24),
          LabelFormField(
            label: context.text.FullName,
            formField: TextFormField(
              decoration: InputDecoration(
                hintText: context.text.Enteryourfullname,
                prefixIcon: Icon(CupertinoIcons.person),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.NationalID,
            formField: TextFormField(
              decoration: InputDecoration(
                hintText: context.text.EnternationalID,
                prefixIcon: Icon(CupertinoIcons.person_2_square_stack),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Email,
            formField: TextFormField(
              decoration: InputDecoration(
                hintText: context.text.Enteryouremail,
                prefixIcon: Icon(CupertinoIcons.mail),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.PhoneNumber,
            formField: TextFormField(
              decoration: InputDecoration(
                hintText: context.text.Enteryourphonenumber,
                prefixIcon: Icon(CupertinoIcons.phone),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Country,
            formField: TextFormField(
              decoration: InputDecoration(
                hintText: context.text.Egypt,
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Government,
            formField: TextFormField(
              decoration: InputDecoration(
                hintText: context.text.Dakahlia,
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.City,
            formField: TextFormField(
              decoration: InputDecoration(
                hintText: context.text.Mansoura,
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Religion,
            formField: TextFormField(
              decoration: InputDecoration(
                hintText: context.text.Muslim,
                prefixIcon: Icon(CupertinoIcons.person),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
