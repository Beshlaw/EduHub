import 'dart:developer';

import 'package:edu_hub/core/constants/app_constants.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/core/utils/app_shared_preferences.dart';
import 'package:edu_hub/core/widgets/label_form_field.dart';
import 'package:edu_hub/core/widgets/container_big_shadow.dart';
import 'package:edu_hub/features/auth/view/screens/login_screen.dart';
import 'package:edu_hub/features/profile/models/profile_response_model.dart';
import 'package:edu_hub/features/profile/view/widgets/logout_button.dart';
import 'package:edu_hub/core/widgets/warning_dialog.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PersonalInformationForm extends StatelessWidget {
  const PersonalInformationForm({super.key, required this.data});
  final Data data;

  @override
  Widget build(BuildContext context) {
    return ContainerBigShadow(
      isStroked: true,
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.text.PersonalInformation,
              style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
            ),
            Gap(AppHeights.as32),
            LabelFormField(
              label: context.text.NameinArabic,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: '${data.afname} ${data.alname}',
                ),
              ),
            ),
            LabelFormField(
              label: context.text.NameinEnglish,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText:
                      '${kCapitalize(data.fname)} ${kCapitalize(data.lname)}',
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Email,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: data.emailAddress,
                  prefixIcon: Icon(CupertinoIcons.mail),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.PhoneNumber,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: data.phone.toString(),
                  prefixIcon: Icon(CupertinoIcons.phone),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Country,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: kCapitalize(data.address),
                  prefixIcon: Icon(CupertinoIcons.location),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Government,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: kCapitalize(data.government),
                  prefixIcon: Icon(CupertinoIcons.location),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.City,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: kCapitalize(data.city),
                  prefixIcon: Icon(CupertinoIcons.location),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Religion,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: kCapitalize(data.gender),
                  prefixIcon: Icon(CupertinoIcons.person),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Nationality,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: kCapitalize(data.address),
                  prefixIcon: Icon(CupertinoIcons.person),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.save_outlined),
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
            Gap(AppHeights.as16),
            LogoutButton(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => WarningDialog(
                    onPressed: () {
                      AppPreferences().removeData(AppConstants.token);
                      log('Token removed from shared preferences');
                      RoutesManager.toReplace(context, LoginScreen.routeName);
                    },
                    img: KImagesProvider.kWarning,
                    isBlue: false,
                    title: context.text.LogOut,
                    subTitle: context.text.Areyousureyouwanttologout,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
