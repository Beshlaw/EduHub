import 'package:flutter/material.dart';

class RoutesManager {
  static void to(BuildContext context, String routeName) {
    Navigator.pushNamed(context, routeName);
  }

  static void toReplace(BuildContext context, String routeName) {
    Navigator.pushReplacementNamed(context, routeName);
  }

  static void back(BuildContext context) {
    Navigator.pop(context);
  }

  static void backReplace(BuildContext context, String routeName) {
    Navigator.popUntil(context, (route) {
      return route.settings.name == routeName || route.isFirst;
    });
  }
}
