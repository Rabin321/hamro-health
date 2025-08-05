import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

/// Abstract class for email login repository.
abstract class LoginRepository {
  const LoginRepository();

  Future<Response> login({
    required String type,
    required String email,
    required String password,
    required BuildContext context,
  });
}
