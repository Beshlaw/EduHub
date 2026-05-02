part of 'payment_cubit.dart';

sealed class PaymentState {}

final class PaymentInitial extends PaymentState {}

final class PaymentFeesSelect extends PaymentState {}

final class PaymentMethodSelect extends PaymentState {}

final class PaymentFawrySelected extends PaymentState {}
