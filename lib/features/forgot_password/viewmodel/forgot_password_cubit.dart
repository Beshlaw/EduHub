import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordState {
  const ForgotPasswordState({
    required this.stepIndex,
    required this.showSuccessDialog,
  });

  final int stepIndex;
  final bool showSuccessDialog;

  ForgotPasswordState copyWith({int? stepIndex, bool? showSuccessDialog}) {
    return ForgotPasswordState(
      stepIndex: stepIndex ?? this.stepIndex,
      showSuccessDialog: showSuccessDialog ?? this.showSuccessDialog,
    );
  }
}

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit()
    : super(const ForgotPasswordState(stepIndex: 0, showSuccessDialog: false));

  void nextStep() {
    if (state.stepIndex < 2) {
      emit(state.copyWith(stepIndex: state.stepIndex + 1));
    }
  }

  void completeReset() {
    emit(state.copyWith(showSuccessDialog: true));
  }

  void consumeSuccessDialog() {
    emit(state.copyWith(showSuccessDialog: false));
  }
}
