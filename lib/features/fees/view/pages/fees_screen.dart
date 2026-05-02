import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/features/fees/view/pages/payment_screen.dart';
import 'package:edu_hub/features/fees/view/widgets/fees_card.dart';
import 'package:edu_hub/features/fees/view/widgets/fees_info_tile.dart';
import 'package:edu_hub/features/fees/viewmodel/fees_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FeesScreen extends StatelessWidget {
  const FeesScreen({super.key});

  static const String routeName = '/fees';

  @override
  Widget build(BuildContext context) {
    final FeesViewModel viewModel = FeesViewModel();
    final feesInfo = viewModel.buildFeesInfo(context);
    final academicFees = viewModel.buildAcademicFees();
    return Scaffold(
      appBar: customAllAppBar(context, context.text.Fees),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: EdgeInsets.all(AppPadding.as24),
        child: ListView(
          children: [
            Column(
              children: List.generate(
                feesInfo.length,
                (index) => FeesInfoTile(
                  color: feesInfo[index].color,
                  icon: feesInfo[index].icon,
                  title: feesInfo[index].title,
                  amount: feesInfo[index].amount,
                  description: feesInfo[index].description,
                ),
              ),
            ),
            Gap(AppPadding.as32),
            ElevatedButton(
              onPressed: () {
                RoutesManager.to(context, PaymentScreen.routeName);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.payment_rounded,
                    size: AppWidths.as20,
                    color: kWhite,
                  ),
                  Gap(AppPadding.as6),
                  Text(
                    context.text.PayUnpaidFees,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kWhite,
                    ),
                  ),
                ],
              ),
            ),
            Gap(AppPadding.as32),
            Text(
              context.text.AcademicFees,
              style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
            ),
            Gap(AppPadding.as16),
            Column(
              children: List.generate(
                academicFees.length,
                (index) => FeesCard(
                  isPaid: academicFees[index].isPaid,
                  title: academicFees[index].title,
                  year: academicFees[index].year,
                  amount: academicFees[index].amount,
                  paidDate: academicFees[index].paidDate,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
