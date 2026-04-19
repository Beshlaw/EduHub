import 'package:edu_hub/core/helpers.dart';
import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/presentation/floatiang_chat_button/floatiang_chat_button.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SmartSummariesScreen extends StatelessWidget {
  const SmartSummariesScreen({super.key});
  static String routeName = '/smart-summaries';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kFrameBackground,
      appBar: customAllAppBar(context, context.text.SmartSummaries),
      drawer: CustomDrawer(),
      body: Padding(
        padding: EdgeInsets.all(AppPadding.as32),
        child: Stack(
          children: [
            ListView(
              children: [
                SectionCounter(
                  sectionNumber: '1',
                  title: context.text.ChooseSubject,
                  withNum: true,
                ),
                Gap(AppPadding.as12),
                CoursesContainer(),
                Gap(AppHights.as16),
                SectionCounter(
                  withNum: true,
                  sectionNumber: '2',
                  title: context.text.ChooseLecturetoSummarize,
                ),
                Gap(AppPadding.as12),
                CoursesContainer(),
                Gap(AppHights.as16),
                SectionCounter(
                  withNum: false,
                  sectionNumber: '3',
                  title: context.text.SummaryLength,
                ),
                Gap(AppPadding.as12),
                SummaryLenghtRow(itemList: getSummaryLenths(context)),
                Gap(AppHights.as16),
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    context.text.CreateSummary,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kWhite,
                    ),
                  ),
                ),
                Gap(AppHights.as48),
              ],
            ),
            FloatingChatButton(),
          ],
        ),
      ),
    );
  }
}

class SummaryLenghtRow extends StatefulWidget {
  const SummaryLenghtRow({super.key, required this.itemList});
  final List itemList;

  @override
  State<SummaryLenghtRow> createState() => _SummaryLenghtRowState();
}

class _SummaryLenghtRowState extends State<SummaryLenghtRow> {
  int selectedItem = 0;
  @override
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        widget.itemList.length,
        (index) => SummaryLenghtItem(
          isSelected: selectedItem == index,
          title: widget.itemList[index],
          onTap: () {
            setState(() {
              selectedItem = index;
            });
          },
        ),
      ),
    );
  }
}

class SummaryLenghtItem extends StatelessWidget {
  const SummaryLenghtItem({
    super.key,
    required this.isSelected,
    required this.title,
    required this.onTap,
  });
  final bool isSelected;
  final String title;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        height: AppHights.as36,
        width: AppWidths.as104,
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : kGrey,
          borderRadius: BorderRadius.circular(AppRadius.as10),
        ),
        child: Center(
          child: Text(
            title,
            style: context.textTheme.bodyMedium!.copyWith(
              color: isSelected ? kWhite : kDescription,
            ),
          ),
        ),
      ),
    );
  }
}

class CoursesContainer extends StatelessWidget {
  const CoursesContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppHights.as242,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.as16),
        border: Border.all(color: kLightGray),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.as16),
        child: ListView(
          shrinkWrap: true,
          children: List.generate(8, (index) => ItemLine()),
        ),
      ),
    );
  }
}

class ItemLine extends StatelessWidget {
  const ItemLine({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as16,
        vertical: AppPadding.as12,
      ),
      decoration: BoxDecoration(
        color: kWhite,
        border: Border(bottom: BorderSide(color: kLightGray)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('data', style: context.textTheme.labelMedium),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.as4,
              vertical: AppPadding.as2,
            ),
            decoration: BoxDecoration(
              color: kGrey,
              borderRadius: BorderRadius.circular(AppRadius.as8),
            ),
            child: Text('data', style: context.textTheme.labelMedium),
          ),
        ],
      ),
    );
  }
}

class SectionCounter extends StatelessWidget {
  const SectionCounter({
    super.key,
    required this.sectionNumber,
    required this.title,
    required this.withNum,
  });
  final String sectionNumber;
  final String title;
  final bool withNum;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        withNum
            ? Container(
                padding: EdgeInsets.all(AppPadding.as10),
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  sectionNumber,
                  style: context.textTheme.bodyMedium!.copyWith(color: kWhite),
                ),
              )
            : SizedBox(),
        Gap(AppWidths.as8),
        Text(
          title,
          style: context.textTheme.bodyMedium!.copyWith(color: kBodyText),
        ),
      ],
    );
  }
}
