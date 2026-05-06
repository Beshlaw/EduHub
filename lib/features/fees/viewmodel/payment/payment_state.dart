part of 'payment_cubit.dart';

sealed class PaymentState {}

final class PaymentFeesSelect extends PaymentState {
  final List<AcademicFeeModel> fees = [
    AcademicFeeModel(
      id: 3,
      title: "Fourth Year",
      amount: 2000,
      isPaid: false,
      year: '2025-2026',
    ),
    AcademicFeeModel(
      id: 4,
      title: "Third Year",
      amount: 1500,
      isPaid: false,
      year: '2025-2026',
    ),
    AcademicFeeModel(
      id: 5,
      title: "Second Year",
      amount: 1000,
      isPaid: false,
      year: '2025-2026',
    ),
  ];
  final int selectedFees;
  final int totalFees;
  PaymentFeesSelect({required this.selectedFees, required this.totalFees});
}

final class PaymentMethodSelect extends PaymentState {
  final List<PaymentMethodModel> paymentMethods = [
    PaymentMethodModel(
      title: StringsConstants.paymentMethod1,
      subtitle: StringsConstants.paymentMethoddes1,
    ),
    PaymentMethodModel(
      title: StringsConstants.paymentMethod2,
      subtitle: StringsConstants.paymentMethoddes2,
    ),
    PaymentMethodModel(
      title: StringsConstants.paymentMethod3,
      subtitle: StringsConstants.paymentMethoddes3,
    ),
  ];
  final int totalFees;
  final String selectedPaymentMethod;
  PaymentMethodSelect({
    required this.totalFees,
    required this.selectedPaymentMethod,
  });
}

final class PaymentFawrySelected extends PaymentState {
  final String code;
  PaymentFawrySelected({required this.code});
}
