import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_constants.dart';
import 'package:hamrohealth/app/api_helpers.dart';
import 'package:hamrohealth/repositories/get_all_child_data_repository.dart';
import 'package:hamrohealth/repositories/get_child_profile_repository.dart';

class GetAllChildDataService implements GetAllChildDataRepository {
  @override
  Future<Response> fetchAllChildData({
    required BuildContext context,
  }) async {
    final Response response = await ApiHelpers.get(
      context: context,
      path: ApiConstants.getAllChildData,
      queryParms: {},
    );

    return response;
  }
}
