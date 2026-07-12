import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:edu_hub/core/services/network/api_service.dart';
import 'package:edu_hub/core/utils/app_shared_preferences.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPreferences().init();
  try {
    final Response response = await ApiService().post(
      endpoint: 'login',
      body: {'username': 'emilys', 'password': 'emilyspass'},
    );
    await AppPreferences().removeData('test_token');
    await AppPreferences().setData('test_token', response.data['accessToken']);
    await ApiService().get(endpoint: 'me');
  } on Exception catch (e) {
    log(e.toString());
  }
}
