import 'dart:developer';

import 'package:edu_hub/core/constants/app_constants.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/core/utils/app_shared_preferences.dart';
import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/features/auth/view/screens/login_screen.dart';
import 'package:edu_hub/features/profile/view/widgets/change_password_form.dart';
import 'package:edu_hub/features/profile/view/widgets/personal_information_page.dart';
import 'package:edu_hub/features/profile/view/widgets/profile_page_selectors.dart';
import 'package:edu_hub/features/profile/viewmodel/profile_cubit.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  static const String routeName = '/profile';

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      PersonalInformationPage(),
      ChangePasswordForm(),
    ];
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state.navigateToLogin) {
          AppPreferences().removeData(AppConstants.token);
          log('Token removed from shared preferences');
          context.read<ProfileCubit>().consumeLogoutNavigation();
          RoutesManager.toReplace(context, LoginScreen.routeName);
        }
      },
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return Scaffold(
            appBar: customAllAppBar(context, context.text.Profile),
            drawer: CustomDrawer(),
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        ProfilePageSelectors(
                          activePage: state.activePage,
                          onTap1: () {
                            // OLD UI LOGIC (commented as requested):
                            // switchPage(0);
                            context.read<ProfileCubit>().switchPage(0);
                          },
                          onTap2: () {
                            // OLD UI LOGIC (commented as requested):
                            // switchPage(1);
                            context.read<ProfileCubit>().switchPage(1);
                          },
                        ),
                        pages[state.activePage],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
