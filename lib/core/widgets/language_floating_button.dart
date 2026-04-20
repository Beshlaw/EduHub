import 'package:edu_hub/core/constants/helpers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageFloatingButton extends StatelessWidget {
  const LanguageFloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () async {
        final String lang = kLocale == kEngLocale ? kArabicLocale : kEngLocale;
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('locale', lang);
        if (context.mounted) {
          Phoenix.rebirth(context);
        }
      },
      child: Icon(CupertinoIcons.globe),
    );
  }
}
