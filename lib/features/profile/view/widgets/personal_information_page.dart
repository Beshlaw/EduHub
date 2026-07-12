import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/profile/view/widgets/personal_information_form.dart';
import 'package:edu_hub/features/profile/view/widgets/profile_picture_container.dart';
import 'package:edu_hub/features/profile/viewmodel/profile_data_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class PersonalInformationPage extends StatefulWidget {
  const PersonalInformationPage({super.key});

  @override
  State<PersonalInformationPage> createState() =>
      _PersonalInformationPageState();
}

class _PersonalInformationPageState extends State<PersonalInformationPage> {
  @override
  void initState() {
    context.read<ProfileDataCubit>().loadProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileDataCubit, ProfileDataState>(
      builder: (context, state) {
        if (state is ProfileDataLoaded) {
          return Column(
            children: [
              ProfilePictureContainer(data: state.data),
              PersonalInformationForm(data: state.data),
            ],
          );
        } else if (state is ProfileDataLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is ProfileDataError) {
          return Center(
            child: Column(
              children: [
                Text(
                  state.message,
                  style: context.textTheme.bodyMedium!.copyWith(
                    color: kBodyText,
                  ),
                ),
                Gap(AppPadding.as16),
                ElevatedButton(
                  onPressed: () {
                    context.read<ProfileDataCubit>().loadProfile();
                  },
                  child: Text(
                    context.text.Refresh,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kWhite,
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Center(child: Text('Unknown state'));
        }
      },
    );
  }
}
