import 'package:flutter_bloc/flutter_bloc.dart';

class SignupNavigatorCounterCubit extends Cubit<int> {
  SignupNavigatorCounterCubit() : super(0);

  void nextPage() => emit(state + 1);
  void previousPage() => emit(state - 1);
  void setPage(int pageNum) => emit(pageNum);
  void reset() => emit(0);
}
