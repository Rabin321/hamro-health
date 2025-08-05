import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

abstract class GetUserDataRepository {
  const GetUserDataRepository();

  Future<Response> getUserData({
    required BuildContext context,
  });
}
