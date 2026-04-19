import 'package:edu_hub/presentation/profile/widgets/dailog_shape.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class WarningDailog extends StatelessWidget {
  const WarningDailog({
    super.key,
    required this.img,
    required this.isBlue,
    required this.title,
    required this.subTitle,
    required this.onPressed,
  });
  final String img;
  final bool isBlue;
  final String title;
  final String subTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DailogShape(
      child: SizedBox(
        height: AppHights.as370,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [CloseButton()],
            ),
            SvgPicture.asset(img, width: AppWidths.as92),
            Text(
              title,
              style: context.textTheme.headlineLarge!.copyWith(
                color: isBlue ? kPrimaryColor : kError,
              ),
            ),
            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium!.copyWith(color: kBodyText),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isBlue ? kPrimaryColor : kError,
                    elevation: 0,
                  ),
                  child: Text(
                    title,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kWhite,
                    ),
                  ),
                ),
                Gap(AppHights.as16),
                ElevatedButton(
                  onPressed: () {
                    RoutesManger.back(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    side: BorderSide(color: kDescription),
                    elevation: 0,
                  ),
                  child: Text(
                    context.text.Cancel,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kDescription,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
