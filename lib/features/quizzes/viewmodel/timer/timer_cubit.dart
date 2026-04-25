import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

class TimerState {
  final int startTime;
  TimerState({required this.startTime});
}

class TimerCubit extends Cubit<TimerState> {
  TimerCubit() : super(TimerState(startTime: 30 * 60));
  Timer? _timer;

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      int currentStartTime = state.startTime;
      if (currentStartTime > 0 && _timer?.isActive == true) {
        emit(TimerState(startTime: currentStartTime - 1));
      } else {
        _timer?.cancel();
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
