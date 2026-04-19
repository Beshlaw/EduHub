import 'package:edu_hub/presentation/login/login_screen.dart';
import 'package:edu_hub/presentation/login/widgets/label_form_field.dart';
import 'package:edu_hub/presentation/profile/widgets/container_big_shadow.dart';
import 'package:edu_hub/presentation/profile/widgets/logout_button.dart';
import 'package:edu_hub/presentation/profile/widgets/warning_dailog.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/images_provider.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PersonalInformationForm extends StatelessWidget {
  const PersonalInformationForm({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerBigShadow(
      isStrocked: true,
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.text.PersonalInformation,
              style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
            ),
            Gap(AppHights.as32),
            LabelFormField(
              label: context.text.NameinArabic,
              formField: TextFormField(
                decoration: InputDecoration(hintText: 'data'),
              ),
            ),
            LabelFormField(
              label: context.text.NameinEnglish,
              formField: TextFormField(
                decoration: InputDecoration(hintText: 'data'),
              ),
            ),
            LabelFormField(
              label: context.text.Email,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: 'data',
                  prefixIcon: Icon(CupertinoIcons.mail),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.PhoneNumber,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: 'data',
                  prefixIcon: Icon(CupertinoIcons.phone),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Country,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: 'data',
                  prefixIcon: Icon(CupertinoIcons.location),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Government,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: 'data',
                  prefixIcon: Icon(CupertinoIcons.location),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.City,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: 'data',
                  prefixIcon: Icon(CupertinoIcons.location),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Religion,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: 'data',
                  prefixIcon: Icon(CupertinoIcons.person),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Nationality,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: 'data',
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
            Gap(AppHights.as16),
            LogoutButton(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => WarningDailog(
                    onPressed: () {
                      RoutesManger.toReplace(context, LoginScreen.routeName);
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
