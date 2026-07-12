import 'package:dio/dio.dart';
import 'package:edu_hub/core/models/login_user_model.dart';
import 'package:edu_hub/core/models/user_register_data_model.dart';
import 'package:edu_hub/core/services/network/api_service.dart';
import 'package:edu_hub/core/services/network/endpoints.dart';

class NetworkServices {
  final ApiService _apiService = ApiService();

  Future<Response> loginUser(LoginUserModel user) async {
    return await _apiService.post(
      endpoint: Endpoints.login,
      body: {"email": user.email, "pass": user.password},
    );
  }

  Future<Response> registerUser(UserRegisterDataModel user) async {
    return await _apiService.post(
      endpoint: Endpoints.signup,
      body: user.toJson(),
    );
  }

  Future<Response> forgetPassword(String email) async {
    return await _apiService.post(
      endpoint: Endpoints.forgetPassword,
      body: {"email": email},
    );
  }

  Future<Response> resetPassword(String newPassword) async {
    return await _apiService.post(
      endpoint: Endpoints.resetPassword,
      body: {"new_pass": newPassword},
    );
  }

  Future<Response> getDashboard() async {
    return await _apiService.post(endpoint: Endpoints.dashboard);
  }

  Future<Response> getProfile() async {
    return await _apiService.post(endpoint: Endpoints.profile);
  }

  Future<Response> getExam() async {
    return await _apiService.post(endpoint: Endpoints.exam);
  }

  Future<Response> getExamQuestions(int examId) async {
    return await _apiService.post(
      endpoint: Endpoints.examQuestions,
      body: {"exam_id": examId},
    );
  }

  Future<Response> getFees() async {
    return await _apiService.post(endpoint: Endpoints.fees);
  }

  Future<Response> getCourses() async {
    return await _apiService.post(endpoint: Endpoints.courses);
  }

  Future<Response> sendAiChatRequest({Map<String, dynamic>? body}) async {
    return await _apiService.post(endpoint: Endpoints.aiChat, body: body);
  }
}
