import 'dart:math';
import 'package:edu_hub/core/constants/strings_constants.dart';
import 'package:edu_hub/features/fees/model/academic_fee_model.dart';
import 'package:edu_hub/features/fees/model/payment_method_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit() : super(PaymentFeesSelect(selectedFees: 0, totalFees: 0));

  int totalFees = 0;
  Set<int> selectedFees = {};
  String selectedPaymentMethod = StringsConstants.paymentMethod1;

  void addFees(AcademicFeeModel fee) {
    selectedFees.add(fee.id);
    totalFees += fee.amount;
    emit(
      PaymentFeesSelect(
        selectedFees: selectedFees.length,
        totalFees: totalFees,
      ),
    );
  }

  void removeFees(AcademicFeeModel fee) {
    selectedFees.remove(fee.id);
    totalFees -= fee.amount;
    emit(
      PaymentFeesSelect(
        selectedFees: selectedFees.length,
        totalFees: totalFees,
      ),
    );
  }

  void selectPaymentMethod(String method) {
    selectedPaymentMethod = method;
    emit(
      PaymentMethodSelect(
        totalFees: totalFees,
        selectedPaymentMethod: selectedPaymentMethod,
      ),
    );
  }

  String _generate6DigitCode() {
    final random = Random();
    int code = 100000000 + random.nextInt(900000000);
    return code.toString();
  }

  void regenerateFawryCode() {
    if (state is PaymentFawrySelected) {
      emit(PaymentFawrySelected(code: _generate6DigitCode()));
    }
  }

  void screenChangerForward() {
    if (state is PaymentFeesSelect) {
      emit(
        PaymentMethodSelect(
          totalFees: totalFees,
          selectedPaymentMethod: selectedPaymentMethod,
        ),
      );
    } else if (state is PaymentMethodSelect) {
      emit(PaymentFawrySelected(code: _generate6DigitCode()));
    }
  }

  String? screenChangerBackward() {
    if (state is PaymentMethodSelect) {
      emit(
        PaymentFeesSelect(
          selectedFees: selectedFees.length,
          totalFees: totalFees,
        ),
      );
    } else if (state is PaymentFawrySelected) {
      emit(
        PaymentMethodSelect(
          totalFees: totalFees,
          selectedPaymentMethod: selectedPaymentMethod,
        ),
      );
    } else {
      return 'pop';
    }
    return null;
  }
}
