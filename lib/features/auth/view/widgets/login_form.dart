import 'package:edu_hub/features/forgot_password/view/pages/forget_password_screen.dart';
import 'package:edu_hub/features/home/view/pages/home_screen.dart';
import 'package:edu_hub/features/auth/viewmodel/login/login_cubit.dart';
import 'package:edu_hub/features/auth/view/widgets/accoun_question.dart';
import 'package:edu_hub/features/auth/view/widgets/auth_container.dart';
import 'package:edu_hub/core/widgets/label_form_field.dart';
import 'package:edu_hub/core/widgets/password_text_form_field.dart';
import 'package:edu_hub/features/auth/view/widgets/remember_me_box.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/auth/view/screens/signup_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state.navigateToHome) {
          context.read<LoginCubit>().consumeNavigation();
          RoutesManager.toReplace(context, HomeScreen.routeName);
        } else if (state.errorMessage != null &&
            state.errorMessage!.isNotEmpty) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      child: AuthContainer(
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.text.Login,
                style: context.textTheme.titleLarge!.copyWith(
                  color: kTitleText,
                ),
              ),
              Gap(AppPadding.as18),
              LabelFormField(
                label: context.text.Username,
                formField: TextFormField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    hintText: context.text.Enterusername,
                    prefixIcon: Icon(CupertinoIcons.person),
                  ),
                ),
              ),
              LabelFormField(
                label: context.text.Password,
                formField: PasswordTextFormField(
                  controller: _passwordController,
                  hintText: context.text.Enterpassword,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RememberMeBox(),
                  TextButton(
                    style: TextButton.styleFrom(overlayColor: kPrimaryColor),
                    onPressed: () {
                      RoutesManager.to(context, ForgetPasswordScreen.routeName);
                    },
                    child: Text(
                      context.text.Forgotpasswordq,
                      style: context.textTheme.labelLarge!.copyWith(
                        color: kPrimaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  // OLD UI LOGIC (commented as requested):
                  // RoutesManager.toReplace(context, HomeScreen.routeName);
                  context.read<LoginCubit>().submitLogin(
                    username: _usernameController.text,
                    password: _passwordController.text,
                  );
                },
                child: Text(
                  context.text.Login,
                  style: context.textTheme.bodyMedium!.copyWith(
                    color: kFrameBackground,
                  ),
                ),
              ),
              Gap(AppPadding.as24),
              AccountQuestion(
                onPressed: () {
                  RoutesManager.to(context, SignupScreen.routeName);
                },
                question: context.text.Donthaveanaccount,
                answer: context.text.Signup,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
