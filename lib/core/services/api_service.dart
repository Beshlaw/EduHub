import 'package:dio/dio.dart';
import 'package:edu_hub/core/models/user_data_model.dart';
import 'package:edu_hub/core/models/user_register_data_model.dart';

class ApiService {
  final Dio apiClient = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
  Future<UserDataModel> loginService(String email, String password) async {
    try {
      final response = await apiClient.post(
        '/login',
        data: {'email': email, 'password': password},
      );
      if (response.statusCode == 200) {
        return UserDataModel.fromJson(response.data);
      } else {
        throw Exception('Failed to login');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<UserDataModel> signupService(UserRegisterDataModel userData) async {
    try {
      final response = await apiClient.post('/signup', data: {});
      if (response.statusCode == 201) {
        return UserDataModel.fromJson(response.data);
      } else {
        throw Exception('Failed to signup');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
