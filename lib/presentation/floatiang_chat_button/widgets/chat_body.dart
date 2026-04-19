import 'package:edu_hub/presentation/ai_assistant/ai_assistant_screen.dart';
import 'package:edu_hub/presentation/floatiang_chat_button/widgets/send_message_row.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:edu_hub/presentation/resources/shadows.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ChatBody extends StatelessWidget {
  const ChatBody({super.key, this.onTap, required this.inScreen});
  final void Function()? onTap;
  final bool inScreen;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ChatHeader(onTap: onTap, inScreen: inScreen),
        Chats(),
        Divider(color: kLightGray),
        ChatFooter(),
      ],
    );
  }
}

class ChatFooter extends StatelessWidget {
  const ChatFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as16,
        vertical: AppPadding.as12,
      ),
      child: SendMessageRow(),
    );
  }
}

class Chats extends StatelessWidget {
  const Chats({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: AppPadding.as16,
          vertical: AppPadding.as12,
        ),
        child: ListView(
          children: [
            Container(
              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.as6),
                  topRight: Radius.circular(AppRadius.as16),
                  bottomLeft: Radius.circular(AppRadius.as16),
                  bottomRight: Radius.circular(AppRadius.as16),
                ),
                boxShadow: klightShadow,
              ),
              padding: EdgeInsets.symmetric(
                vertical: AppHights.as16,
                horizontal: AppWidths.as12,
              ),
              child: Text(
                context.text.HiImNovayourEduHubassistantHowcanIhelpyoutoday,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatHeader extends StatelessWidget {
  const ChatHeader({super.key, this.onTap, required this.inScreen});
  final void Function()? onTap;
  final bool inScreen;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(gradient: kCardAI),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppPadding.as8),
                decoration: BoxDecoration(
                  color: kWhite,
                  borderRadius: BorderRadiusGeometry.circular(999),
                ),
                child: Icon(
                  CupertinoIcons.sparkles,
                  color: kPrimaryColor,
                  size: AppHights.as20,
                ),
              ),
              Gap(AppWidths.as12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    context.text.NovaAI,
                    style: context.textTheme.titleLarge!.copyWith(
                      color: kPrimaryColor,
                    ),
                  ),
                  Text(
                    'Online',
                    style: context.textTheme.displaySmall!.copyWith(
                      color: kDescription,
                    ),
                  ),
                ],
              ),
            ],
          ),
          inScreen
              ? SizedBox()
              : Row(
                  children: [
                    InkWell(
                      onTap: () {
                        RoutesManger.toReplace(
                          context,
                          AiAssistantScreen.routeName,
                        );
                      },
                      child: Icon(
                        Icons.arrow_outward_rounded,
                        color: kPrimaryColor,
                      ),
                    ),
                    Gap(AppWidths.as12),
                    InkWell(
                      onTap: onTap,
                      child: Icon(Icons.close, color: kPrimaryColor),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
