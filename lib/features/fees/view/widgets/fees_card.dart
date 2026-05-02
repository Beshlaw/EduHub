import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/title_sub_bold.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FeesCard extends StatelessWidget {
  const FeesCard({
    super.key,
    required this.isPaid,
    required this.title,
    required this.year,
    this.paidDate,
    required this.amount,
  });

  final bool isPaid;
  final String title;
  final String year;
  final String? paidDate;
  final int amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppPadding.as8),
      decoration: BoxDecoration(
        border: Border.all(
          color: isPaid ? kTitleBackground : klightPink,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(AppRadius.as16),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(AppPadding.as12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppRadius.as16),
                topRight: Radius.circular(AppRadius.as16),
              ),
              color: isPaid ? kPrimaryColor.withAlpha(70) : klightPink,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: context.textTheme.bodyMedium!.copyWith(
                        color: kTitleText,
                      ),
                    ),
                    Gap(AppPadding.as10),
                    Text(
                      year,
                      style: context.textTheme.labelSmall!.copyWith(
                        color: kDescription,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.as12,
                    vertical: AppPadding.as4,
                  ),
                  decoration: BoxDecoration(
                    color: isPaid
                        ? kGreen.withAlpha(100)
                        : kWhite.withAlpha(70),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    isPaid ? context.text.Paid : context.text.Unpaid,
                    style: context.textTheme.displayLarge!.copyWith(
                      color: isPaid ? kDarkGreen : kError,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(AppPadding.as12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(AppRadius.as16),
                bottomRight: Radius.circular(AppRadius.as16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TitleSubBold(
                  title: context.text.Fees,
                  subtitle: '$amount ${context.text.EGP}',
                ),
                isPaid
                    ? TitleSubBold(
                        title: context.text.Date,
                        subtitle: paidDate ?? '',
                        subtitleColor: kBodyText,
                      )
                    : const SizedBox(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
