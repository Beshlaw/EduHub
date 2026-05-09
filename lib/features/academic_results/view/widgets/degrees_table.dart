import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/academic_results/view/widgets/degrees_row.dart';
import 'package:flutter/material.dart';

class DegreesTable extends StatelessWidget {
  const DegreesTable({
    super.key,
    required this.degrees,
    required this.tableHead1,
    required this.tableHead2,
    this.tableHead3,
    required this.tableHeaderText,
  });
  final String tableHeaderText;
  final String tableHead1;
  final String tableHead2;
  final String? tableHead3;
  final List degrees;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.as16,
            vertical: AppPadding.as32,
          ),
          decoration: BoxDecoration(
            color: kPrimaryColor.withAlpha(56),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppRadius.as16),
              topRight: Radius.circular(AppRadius.as16),
            ),
          ),
          child: Text(
            tableHeaderText,
            style: context.textTheme.bodyMedium!.copyWith(color: kTitleText),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.as24,
            vertical: AppPadding.as16,
          ),
          decoration: BoxDecoration(
            color: kWhite,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(AppRadius.as16),
              bottomRight: Radius.circular(AppRadius.as16),
            ),
            border: Border(
              left: BorderSide(color: kGrey, width: 2),
              right: BorderSide(color: kGrey, width: 2),
              bottom: BorderSide(color: kGrey, width: 2),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(AppPadding.as8),
            child: Column(
              children: [
                degrees.isEmpty
                    ? Container(
                        width: double.infinity,
                        margin: EdgeInsets.symmetric(vertical: AppPadding.as24),
                        padding: EdgeInsets.all(AppPadding.as16),
                        decoration: BoxDecoration(
                          color: klightPink,
                          borderRadius: BorderRadius.circular(AppRadius.as10),
                          border: Border.all(color: kPink, width: 2),
                        ),
                        child: Text(
                          context.text.Resultsnotpublishedyet,
                          style: context.textTheme.bodyMedium!.copyWith(
                            color: kError,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : DegreesRow(
                        text1: tableHead1,
                        text2: tableHead2,
                        text3: tableHead3,
                        color: kGrey,
                      ),
                ...List.generate(
                  degrees.length,
                  (index) => DegreesRow(
                    text1: 'text1',
                    text2: 'text2',
                    text3: 'text3',
                    color: index.isEven ? kWhite : kGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
