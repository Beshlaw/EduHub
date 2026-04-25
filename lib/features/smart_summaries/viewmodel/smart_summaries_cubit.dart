import 'package:flutter_bloc/flutter_bloc.dart';

class SmartSummariesState {
  const SmartSummariesState({required this.selectedLengthIndex});

  final int selectedLengthIndex;

  SmartSummariesState copyWith({int? selectedLengthIndex}) {
    return SmartSummariesState(
      selectedLengthIndex: selectedLengthIndex ?? this.selectedLengthIndex,
    );
  }
}

class SmartSummariesCubit extends Cubit<SmartSummariesState> {
  SmartSummariesCubit()
    : super(const SmartSummariesState(selectedLengthIndex: 0));

  void selectLength(int index) {
    emit(state.copyWith(selectedLengthIndex: index));
  }
}
