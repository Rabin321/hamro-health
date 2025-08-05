import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_constants.dart';
import 'package:hamrohealth/app/api_helpers.dart';
import 'package:hamrohealth/repositories/recent_updates_repository.dart';

class RecentUpdatesService implements RecentUpdatesRepository {
  @override
  Future<Response> fetchRecentUpdates({
    required BuildContext context,
  }) async {
    final Response response = await ApiHelpers.get(
      context: context,
      path: ApiConstants.recentUpdates,
      queryParms: {},
    );
    return response;
  }
}
