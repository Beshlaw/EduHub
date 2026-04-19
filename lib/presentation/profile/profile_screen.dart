import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/presentation/profile/widgets/password_settings_page.dart';
import 'package:edu_hub/presentation/profile/widgets/personal_information_page.dart';
import 'package:edu_hub/presentation/profile/widgets/profile_page_selectors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  static const String routeName = '/profile';
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int activePage = 0;
  List<Widget> pages = [PersonalInformationPage(), PasswordSettingsPage()];
  void switchPage(int index) {
    setState(() {
      activePage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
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
                    activePage: activePage,
                    onTap1: () {
                      switchPage(0);
                    },
                    onTap2: () {
                      switchPage(1);
                    },
                  ),
                  pages[activePage],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
