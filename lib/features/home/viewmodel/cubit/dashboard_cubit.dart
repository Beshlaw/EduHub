import 'package:edu_hub/core/services/network_services.dart';
import 'package:edu_hub/features/home/model/dashboard_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit() : super(DashboardLoading());
  void loadDashboard() async {
    emit(DashboardLoading());
    try {
      final response = await NetworkServices().getDashboard();
      final data = DashboardResponseModel.fromJson(response.data);
      emit(DashboardLoaded(data: data.data));
    } catch (e) {
      emit(DashboardError(message: e.toString()));
    }
  }
}
