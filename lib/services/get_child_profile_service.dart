import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_constants.dart';
import 'package:hamrohealth/app/api_helpers.dart';
import 'package:hamrohealth/repositories/get_child_profile_repository.dart';

class GetChildProfileService implements GetChildProfileRepository {
  @override
  Future<Response> fetchChildProfile({
    required BuildContext context,
    required int id,
  }) async {
    final Response response = await ApiHelpers.get(
      context: context,
      path: "${ApiConstants.getChildProfile}/$id/medical",
      queryParms: {},
    );

    return response;
  }
}
