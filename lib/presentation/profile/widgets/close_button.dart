import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:flutter/material.dart';

class CloseButton extends StatelessWidget {
  const CloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        RoutesManger.back(context);
      },
      child: Container(
        padding: EdgeInsets.all(AppPadding.as4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99),
          color: kDescription,
        ),
        child: Icon(Icons.close, size: AppHights.as12, color: kWhite),
      ),
    );
  }
}
