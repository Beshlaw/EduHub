import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/academic_results/model/academic_result_selector_model.dart';
import 'package:edu_hub/features/academic_results/viewmodel/academic_result_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AcademicResultViewmodel {
  static List<AcademicResultSelectorModel> getResultsTypes(
    BuildContext context,
  ) => [
    AcademicResultSelectorModel(
      title: context.text.AcademeicResults,
      icon: Icons.school_outlined,
      subTitle: context.text.Viewyouracademicresultsforallacademicyears,
      color: kAcademicResultsColor,
      onTap: () {
        context.read<AcademicResultCubit>().getAcademicResultsFinal();
      },
    ),
    AcademicResultSelectorModel(
      title: context.text.PracticalOral,
      icon: Icons.ads_click_outlined,
      subTitle: context.text.Viewyourpracticalandoralexamresults,
      color: kLightGreen,
      onTap: () {
        context.read<AcademicResultCubit>().getAcademicResultPracticalOral();
      },
    ),
    AcademicResultSelectorModel(
      title: context.text.ElectronicExamsResults,
      icon: Icons.computer_outlined,
      subTitle: context.text.Viewyourelectronicexamresults,
      color: kOrangeYellow,
      onTap: () {
        context.read<AcademicResultCubit>().getAcademicResultElectronicExams();
      },
    ),
  ];
}
