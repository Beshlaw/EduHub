import 'package:edu_hub/presentation/home/widgets/home_custom_container.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:flutter/cupertino.dart';

class InsightsGrid extends StatelessWidget {
  const InsightsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: AppWidths.as196 / AppHights.as73,
        mainAxisSpacing: AppPadding.as16,
        crossAxisSpacing: AppPadding.as16,
      ),
      children: [
        HomeTopContainer(
          title: '156',
          subtitle: 'Credit Hours',
          color: kOrange,
          icon: CupertinoIcons.book,
        ),
        HomeTopContainer(
          title: '8',
          subtitle: 'Days to Exam',
          color: kPink,
          icon: CupertinoIcons.calendar,
        ),
        HomeTopContainer(
          title: '3.85',
          subtitle: 'GPA',
          color: kGreen,
          icon: CupertinoIcons.star,
        ),
        HomeTopContainer(
          title: '12',
          subtitle: 'Current Courses',
          color: kLightBlue,
          icon: CupertinoIcons.book,
        ),
      ],
    );
  }
}
