import 'package:edu_hub/core/cubits/cubit/signup_navigator_counter_cubit.dart';
import 'package:edu_hub/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

extension ThemeDataExtension on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
  S get text => S.of(this);
  SignupNavigatorCounterCubit get signupNavigator =>
      read<SignupNavigatorCounterCubit>();
}
