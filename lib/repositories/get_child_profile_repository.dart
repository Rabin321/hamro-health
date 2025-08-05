import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

abstract class GetChildProfileRepository {
  const GetChildProfileRepository();

  Future<Response> fetchChildProfile({
    required BuildContext context,
    required int id,
  });
}
