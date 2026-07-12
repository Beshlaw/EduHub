import 'package:edu_hub/features/home/model/dashboard_response_model.dart';
import 'package:edu_hub/features/home/view/widgets/home_custom_container.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/features/home/viewmodel/cubit/dashboard_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InsightsGrid extends StatelessWidget {
  const InsightsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final Data data =
        (context.read<DashboardCubit>().state as DashboardLoaded).data;
    return GridView(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: AppWidths.as196 / AppHeights.as73,
        mainAxisSpacing: AppPadding.as16,
        crossAxisSpacing: AppPadding.as16,
      ),
      children: [
        HomeTopContainer(
          title: '${data.totalCreditHours}',
          subtitle: 'Credit Hours',
          color: kOrange,
          icon: CupertinoIcons.book,
        ),
        HomeTopContainer(
          title: data.closestUpcomingExam == false
              ? 'none'
              : '${data.closestUpcomingExam}',
          subtitle: 'Days to Exam',
          color: kPink,
          icon: CupertinoIcons.calendar,
        ),
        HomeTopContainer(
          title: data.cgpa,
          subtitle: 'GPA',
          color: kGreen,
          icon: CupertinoIcons.star,
        ),
        HomeTopContainer(
          title: '${data.coursesInYourGrade}',
          subtitle: 'Current Courses',
          color: kLightBlue,
          icon: CupertinoIcons.book,
        ),
      ],
    );
  }
}
