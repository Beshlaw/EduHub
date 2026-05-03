import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

part 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit() : super(PaymentFeesSelect());

  String _generate6DigitCode() {
    final random = Random();
    int code = 100000000 + random.nextInt(900000000);
    return code.toString();
  }

  void screenChangerForward() {
    if (state is PaymentFeesSelect) {
      emit(PaymentMethodSelect());
    } else if (state is PaymentMethodSelect) {
      emit(PaymentFawrySelected(code: _generate6DigitCode()));
    }
  }

  void regenerateFawryCode() {
    if (state is PaymentFawrySelected) {
      emit(PaymentFawrySelected(code: _generate6DigitCode()));
    }
  }

  String? screenChangerBackward() {
    if (state is PaymentMethodSelect) {
      emit(PaymentFeesSelect());
    } else if (state is PaymentFawrySelected) {
      emit(PaymentMethodSelect());
    } else {
      return 'pop';
    }
    return null;
  }
}
