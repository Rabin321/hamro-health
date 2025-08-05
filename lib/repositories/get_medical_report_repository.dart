import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

abstract class MedicalReportRepository {
  const MedicalReportRepository();

  Future<Response> getMedicalReport({
    required BuildContext context,
  });
}
