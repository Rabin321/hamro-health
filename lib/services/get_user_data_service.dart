import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_constants.dart';
import 'package:hamrohealth/app/api_helpers.dart';
import 'package:hamrohealth/repositories/get_user_data_repository.dart';

class GetUserDataService implements GetUserDataRepository {
  @override
  Future<Response> getUserData({
    required BuildContext context,
  }) async {
    final Response response = await ApiHelpers.get(
      context: context,
      path: ApiConstants.getUserData,
      queryParms: {},
    );
    return response;
  }
}
