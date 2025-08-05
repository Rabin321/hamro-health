import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_constants.dart';
import 'package:hamrohealth/app/api_helpers.dart';
import 'package:hamrohealth/repositories/login_repository.dart';

class LoginService implements LoginRepository {
  @override
  Future<Response> login(
      {required String type,
      required String email,
      required String password,
      required BuildContext context}) async {
    final Response response = await ApiHelpers.post(
        context: context,
        path: ApiConstants.login,
        body: {"type": type, "email": email, "password": password});
    return response;
  }
}
