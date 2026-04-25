import 'package:edu_hub/features/home/model/ai_services_model.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/home/view/widgets/ai_container.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:flutter/cupertino.dart';

class AiGrid extends StatelessWidget {
  const AiGrid({super.key});

  @override
  Widget build(BuildContext context) {
    List<AiServicesModel> services = getAiServicesList(context);
    return GridView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppPadding.as16,
        mainAxisSpacing: AppPadding.as16,
        childAspectRatio: AppWidths.as183 / AppHeights.as122,
      ),
      children: List.generate(
        services.length,
        (index) => AiContainer(
          title: services[index].title,
          icon: services[index].icon,
          onTap: () {
            // OLD UI LOGIC (commented as requested):
            // onTap: services[index].onTap,
            RoutesManager.to(context, services[index].routeName);
          },
        ),
      ),
    );
  }
}
