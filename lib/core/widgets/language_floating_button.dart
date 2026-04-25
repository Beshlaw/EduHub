import 'package:edu_hub/features/app/viewmodel/app_preferences_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageFloatingButton extends StatelessWidget {
  const LanguageFloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        // OLD UI LOGIC (commented as requested):
        // final String lang = kLocale == kEngLocale ? kArabicLocale : kEngLocale;
        // final SharedPreferences prefs = await SharedPreferences.getInstance();
        // await prefs.setString('locale', lang);
        // if (context.mounted) {
        //   Phoenix.rebirth(context);
        // }
        context.read<AppPreferencesCubit>().toggleLocale();
      },
      child: Icon(CupertinoIcons.globe),
    );
  }
}
