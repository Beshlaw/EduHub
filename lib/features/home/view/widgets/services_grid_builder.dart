import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/home/model/student_services_model.dart';
import 'package:edu_hub/features/home/view/widgets/student_service_container.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:flutter/cupertino.dart';

class ServicesGridBuilder extends StatelessWidget {
  const ServicesGridBuilder({super.key, required this.studentServices});

  final List<StudentServicesModel> studentServices;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: studentServices.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppPadding.as16,
        mainAxisSpacing: AppPadding.as16,
        childAspectRatio: AppWidths.as183 / AppHeights.as100,
      ),
      itemBuilder: (context, index) => StudentServiceContainer(
        studentServices: studentServices[index],
        onTap: () {
          RoutesManager.to(context, studentServices[index].route);
        },
      ),
    );
  }
}
