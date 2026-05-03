part of 'payment_cubit.dart';

sealed class PaymentState {}

final class PaymentFeesSelect extends PaymentState {}

final class PaymentMethodSelect extends PaymentState {}

final class PaymentFawrySelected extends PaymentState {
  final String code;

  PaymentFawrySelected({required this.code});
}
