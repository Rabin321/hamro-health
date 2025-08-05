import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_constants.dart';
import 'package:hamrohealth/app/api_helpers.dart';
import 'package:hamrohealth/repositories/get_medical_report_repository.dart';

class MedicalReportService implements MedicalReportRepository {
  @override
  Future<Response> getMedicalReport({
    required BuildContext context,
  }) async {
    final Response response = await ApiHelpers.get(
      context: context,
      path: ApiConstants.getMedicalReport,
      queryParms: {},
    );
    return response;
  }
}
