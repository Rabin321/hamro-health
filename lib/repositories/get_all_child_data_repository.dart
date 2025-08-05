import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

abstract class GetAllChildDataRepository {
  const GetAllChildDataRepository();

  Future<Response> fetchAllChildData({
    required BuildContext context,
  });
}
