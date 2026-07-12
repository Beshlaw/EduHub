import 'package:edu_hub/core/services/network_services.dart';
import 'package:edu_hub/features/profile/models/profile_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_data_state.dart';

class ProfileDataCubit extends Cubit<ProfileDataState> {
  ProfileDataCubit() : super(ProfileDataLoading());
  void loadProfile() async {
    emit(ProfileDataLoading());
    try {
      final response = await NetworkServices().getProfile();
      final data = ProfileResponseModel.fromJson(response.data);
      emit(ProfileDataLoaded(data: data.data));
    } catch (e) {
      emit(ProfileDataError(message: e.toString()));
    }
  }
}
