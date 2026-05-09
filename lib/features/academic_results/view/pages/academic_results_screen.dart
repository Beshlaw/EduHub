import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/features/academic_results/view/widgets/academic_result_final_body.dart';
import 'package:edu_hub/features/academic_results/view/widgets/result_type_state_body.dart';
import 'package:edu_hub/features/academic_results/viewmodel/academic_result_viewmodel.dart';
import 'package:edu_hub/features/academic_results/viewmodel/academic_result_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AcademicresultsScreen extends StatelessWidget {
  const AcademicresultsScreen({super.key});
  static const String routeName = '/academic-results';
  @override
  Widget build(BuildContext context) {
    final viewmodel = AcademicResultViewmodel.getResultsTypes(context);
    return Scaffold(
      appBar: customAllAppBar(
        context,
        context.text.AcademeicResults,
        onPressed: () {
          context.read<AcademicResultCubit>().getAcademicResultsInitial() ==
                  null
              ? null
              : Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: EdgeInsets.all(AppPadding.as24),
        child: BlocBuilder<AcademicResultCubit, AcademicResultState>(
          builder: (context, state) {
            if (state is AcademicResultInitial) {
              return ResultTypeStateBody(viewmodel: viewmodel);
            } else if (state is AcademicResultFinal) {
              return AcademicResultFinalBody();
            } else if (state is AcademicResultPracticalOral) {
              return Center(child: Text('Practical and Oral Results'));
            } else if (state is AcademicResultElectronicExams) {
              return Center(child: Text('Electronic Exams Results'));
            } else {
              return Center(child: Text('state is not implemented yet'));
            }
          },
        ),
      ),
    );
  }
}
