import 'package:flutter_bloc/flutter_bloc.dart';
part 'academic_result_state.dart';

class AcademicResultCubit extends Cubit<AcademicResultState> {
  AcademicResultCubit() : super(AcademicResultInitial());
  String? getAcademicResultsInitial() {
    if (state is AcademicResultInitial) {
      return 'pop';
    } else {
      emit(AcademicResultInitial());
      return null;
    }
  }

  void getAcademicResultsFinal() {
    emit(AcademicResultFinal());
  }

  void getAcademicResultPracticalOral() {
    emit(AcademicResultPracticalOral());
  }

  void getAcademicResultElectronicExams() {
    emit(AcademicResultElectronicExams());
  }
}
