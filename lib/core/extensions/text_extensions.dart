import 'package:edu_hub/generated/l10n.dart';
import 'package:flutter/material.dart';

/// General-purpose [BuildContext] extensions for theme and localization.
extension BuildContextExtensions on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
  S get text => S.of(this);
}
