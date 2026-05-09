import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/academic_results/model/academic_result_selector_model.dart';
import 'package:edu_hub/features/academic_results/view/widgets/academic_results_contanier_selector.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ResultTypeStateBody extends StatelessWidget {
  const ResultTypeStateBody({super.key, required this.viewmodel});

  final List<AcademicResultSelectorModel> viewmodel;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text(
          context.text.Results,
          style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
        ),
        Text(
          context.text.Choosethetypeofresultsyouwanttoview,
          style: context.textTheme.bodyMedium!.copyWith(color: kDescription),
        ),
        Gap(AppPadding.as40),
        Column(
          children: List.generate(
            viewmodel.length,
            (index) => AcademicResultsContanierSelector(item: viewmodel[index]),
          ),
        ),
      ],
    );
  }
}
