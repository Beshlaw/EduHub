import 'package:edu_hub/Models/student_services_model.dart';
import 'package:edu_hub/presentation/home/widgets/home_icon_box.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class StudentServiceContainer extends StatelessWidget {
  const StudentServiceContainer({super.key, required this.studentServices});
  final StudentServicesModel studentServices;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(AppPadding.as16),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(AppRadius.as16),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              HomeIconBox(
                color: studentServices.color,
                icon: studentServices.icon,
              ),
              Gap(AppPadding.as8),
              Expanded(
                child: Text(
                  studentServices.title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.displayMedium!.copyWith(
                    color: kBodyText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
