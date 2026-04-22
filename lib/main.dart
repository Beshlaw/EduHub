import 'package:edu_hub/core/utils/app_shared_preferences.dart';
import 'package:edu_hub/my_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPreferences().init();
  runApp(Phoenix(child: MyApp()));
}
