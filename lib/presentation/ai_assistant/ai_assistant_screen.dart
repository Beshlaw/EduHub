import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/presentation/floatiang_chat_button/widgets/chat_body.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/shadows.dart';
import 'package:flutter/material.dart';

class AiAssistantScreen extends StatelessWidget {
  const AiAssistantScreen({super.key});
  static String routeName = '/ai-assistant';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: customAllAppBar(context, context.text.AIAssistant),
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.all(AppPadding.as16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.as16),
            boxShadow: kBigShadow,
            color: kFrameBackground,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.as16),
            child: ChatBody(inScreen: true),
          ),
        ),
      ),
    );
  }
}
