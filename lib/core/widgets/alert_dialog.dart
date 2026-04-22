import 'package:edu_hub/features/auth/view/screens/login_screen.dart';
import 'package:edu_hub/core/widgets/dialog_shape.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class KAlertDialog extends StatelessWidget {
  const KAlertDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return DialogShape(
      child: SizedBox(
        height: AppHeights.as420,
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
                RoutesManager.backReplace(context, LoginScreen.routeName);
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
