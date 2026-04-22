import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:flutter/material.dart';

class CloseButton extends StatelessWidget {
  const CloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        RoutesManager.back(context);
      },
      child: Container(
        padding: EdgeInsets.all(AppPadding.as4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99),
          color: kDescription,
        ),
        child: Icon(Icons.close, size: AppHeights.as12, color: kWhite),
      ),
    );
  }
}
