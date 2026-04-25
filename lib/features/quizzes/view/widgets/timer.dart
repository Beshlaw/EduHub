import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/core/widgets/small_container_light_color.dart';
import 'package:edu_hub/features/quizzes/viewmodel/timer/timer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class KTimer extends StatelessWidget {
  const KTimer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TimerCubit, TimerState>(
      listener: (context, state) {
        if (state.startTime == 0) {
          RoutesManager.toReplace(context, '/quizzes_answers');
        }
      },
      child: SmallContainerLightColor(
        color: kPrimaryColor,
        child: Row(
          children: [
            BlocBuilder<TimerCubit, TimerState>(
              builder: (context, state) {
                final int startTime = state.startTime;
                final String minutes = (startTime ~/ 60).toString().padLeft(
                  2,
                  '0',
                );
                final String seconds = (startTime % 60).toString().padLeft(
                  2,
                  '0',
                );
                return Text(
                  '$minutes:$seconds',
                  style: context.textTheme.displayLarge!.copyWith(
                    color: kTitleText,
                  ),
                );
              },
            ),
            Gap(AppPadding.as2),
            Icon(
              Icons.access_time_rounded,
              color: kTitleText,
              size: AppWidths.as16,
            ),
          ],
        ),
      ),
    );
  }
}
