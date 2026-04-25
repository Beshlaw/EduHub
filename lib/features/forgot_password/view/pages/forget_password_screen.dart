import 'package:edu_hub/core/widgets/alert_dialog.dart';
import 'package:edu_hub/features/auth/view/widgets/auth_header.dart';
import 'package:edu_hub/core/widgets/language_floating_button.dart';
import 'package:edu_hub/features/forgot_password/view/widgets/forget_password_form.dart';
import 'package:edu_hub/features/forgot_password/view/widgets/new_password_form.dart';
import 'package:edu_hub/features/forgot_password/view/widgets/otp_form.dart';
import 'package:edu_hub/features/forgot_password/viewmodel/forgot_password_cubit.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});
  static const String routeName = '/forget_password';

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        _pageController.animateToPage(
          state.stepIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        if (state.showSuccessDialog) {
          context.read<ForgotPasswordCubit>().consumeSuccessDialog();
          showDialog(
            context: context,
            builder: (context) => const KAlertDialog(),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          floatingActionButton: const LanguageFloatingButton(),
          body: SafeArea(
            child: ListView(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppPadding.as32),
                  child: AuthHeader(
                    headline: context.text.ForgotPassword,
                    subHeadline:
                        context.text.Enteryourdetailstoresetyourpassword,
                  ),
                ),
                AspectRatio(
                  aspectRatio: 4 / 6,
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      ForgetPasswordForm(
                        onPressed: () {
                          // OLD UI LOGIC (commented as requested):
                          // nextPage();
                          context.read<ForgotPasswordCubit>().nextStep();
                        },
                      ),
                      OTPForm(
                        onPressed: () {
                          // OLD UI LOGIC (commented as requested):
                          // nextPage();
                          context.read<ForgotPasswordCubit>().nextStep();
                        },
                      ),
                      NewPasswordForm(
                        onPressed: () {
                          // OLD UI LOGIC (commented as requested):
                          // showDialog(
                          //   context: context,
                          //   builder: (context) => KAlertDialog(),
                          // );
                          context.read<ForgotPasswordCubit>().completeReset();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
