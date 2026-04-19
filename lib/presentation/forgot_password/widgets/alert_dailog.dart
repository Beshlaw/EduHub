import 'package:edu_hub/presentation/login/login_screen.dart';
import 'package:edu_hub/presentation/profile/widgets/dailog_shape.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/images_provider.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class KAlertDailog extends StatelessWidget {
  const KAlertDailog({super.key});

  @override
  Widget build(BuildContext context) {
    return DailogShape(
      child: SizedBox(
        height: AppHights.as420,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [CloseButton()],
            ),
            SvgPicture.asset(KImagesProvider.kTrue),
            Text(
              context.text.PasswordSaved,
              style: context.textTheme.headlineLarge!.copyWith(
                color: kPrimaryColor,
              ),
            ),
            Text(
              context.text.YourNewPasswordhasbeenSavedSuccessfuly,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium!.copyWith(color: kBodyText),
            ),
            ElevatedButton(
              onPressed: () {
                RoutesManger.backReplace(context, LoginScreen.routeName);
              },
              child: Text(
                context.text.Login,
                style: context.textTheme.bodyMedium!.copyWith(color: kWhite),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
