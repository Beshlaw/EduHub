import 'package:edu_hub/presentation/floatiang_chat_button/widgets/chat_body.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FloatingChatButton extends StatefulWidget {
  const FloatingChatButton({super.key});

  @override
  State<FloatingChatButton> createState() => _FloatingChatButtonState();
}

class _FloatingChatButtonState extends State<FloatingChatButton> {
  bool isOpened = false;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 16,
      right: 0,
      left: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedCrossFade(
            duration: Duration(milliseconds: 300),
            crossFadeState: isOpened
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: Container(),
            secondChild: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.as16),
              child: Container(
                height: AppHights.as500,
                width: double.infinity,
                decoration: BoxDecoration(color: kFrameBackground),
                child: ChatBody(
                  inScreen: false,
                  onTap: () {
                    setState(() {
                      isOpened = false;
                    });
                  },
                ),
              ),
            ),
          ),
          Gap(AppHights.as16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                backgroundColor: kPrimaryColor,
                foregroundColor: kWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
                onPressed: () {
                  setState(() {
                    isOpened = !isOpened;
                  });
                },
                child: Icon(isOpened ? Icons.close : CupertinoIcons.sparkles),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
