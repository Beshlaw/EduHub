part of 'academic_result_cubit.dart';

sealed class AcademicResultState {}

final class AcademicResultInitial extends AcademicResultState {}

final class AcademicResultFinal extends AcademicResultState {}

final class AcademicResultPracticalOral extends AcademicResultState {}

final class AcademicResultElectronicExams extends AcademicResultState {}
