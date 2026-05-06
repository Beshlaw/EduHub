import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/fees/model/academic_fee_model.dart';
import 'package:edu_hub/features/fees/model/fees_info_model.dart';
import 'package:flutter/material.dart';

class FeesViewModel {
  List<FeesInfoModel> buildFeesInfo(BuildContext context) {
    return [
      FeesInfoModel(
        title: context.text.TotalFees,
        amount: '5000',
        icon: Icons.attach_money_rounded,
        color: kPrimaryColor,
        description: context.text.EGP,
      ),
      FeesInfoModel(
        title: context.text.TotalPaid,
        amount: '3000',
        icon: Icons.money_off_rounded,
        color: kGreen,
        description: context.text.Paid,
      ),
      FeesInfoModel(
        title: context.text.Remaining,
        amount: '2000',
        icon: Icons.money_off_csred_outlined,
        color: kDarkOrange,
        description: context.text.NotPaid,
      ),
    ];
  }

  List<AcademicFeeModel> buildAcademicFees() {
    return const [
      AcademicFeeModel(
        isPaid: false,
        title: 'Fourth Year',
        year: '2024-2025',
        amount: 6500,
        id: 1,
      ),
      AcademicFeeModel(
        isPaid: true,
        title: 'Third Year',
        year: '2023-2024',
        amount: 6000,
        paidDate: '15/09/2023',
        id: 2,
      ),
    ];
  }
}
