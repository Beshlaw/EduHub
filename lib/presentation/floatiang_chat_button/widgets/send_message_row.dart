import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SendMessageRow extends StatelessWidget {
  const SendMessageRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: context.text.Typeyourquestionhere,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.as14),
                borderSide: BorderSide(color: kLightGray, width: 1.26),
              ),
            ),
          ),
        ),
        Gap(AppWidths.as20),
        SizedBox(
          width: AppWidths.as64,
          height: AppHights.as48,
          child: ElevatedButton(
            onPressed: null,
            child: Icon(CupertinoIcons.paperplane, color: kWhite),
          ),
        ),
      ],
    );
  }
}
