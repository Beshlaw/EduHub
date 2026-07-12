import 'package:edu_hub/core/constants/app_constants.dart';
import 'package:edu_hub/core/models/login_user_model.dart';
import 'package:edu_hub/core/services/network_services.dart';
import 'package:edu_hub/core/utils/app_shared_preferences.dart';
import 'package:edu_hub/features/auth/model/login_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  void loginAction(LoginUserModel user) async {
    try {
      emit(LoginLoading());
      final response = await NetworkServices().loginUser(user);
      final data = LoginResponseModel.fromJson(response.data);
      await AppPreferences().removeData(AppConstants.token);
      await AppPreferences().setData(AppConstants.token, data.token);
      emit(LoginSuccess());
    } catch (e) {
      emit(LoginError(message: e.toString()));
    }
  }
}
