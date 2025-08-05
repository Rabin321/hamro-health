import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_exceptions.dart';
import 'package:hamrohealth/model/medical_report_response_model.dart';
import 'package:hamrohealth/repositories/get_medical_report_repository.dart';

part 'medical_report_state.dart';

class MedicalReportCubit extends Cubit<MedicalReportState> {
  final MedicalReportRepository repository;

  MedicalReportCubit(this.repository)
      : super(const MedicalReportState(
          status: MedicalReportStatus.initial,
          reports: [],
          error: '',
        ));

  Future<void> getMedicalReport({required BuildContext context}) async {
    emit(state.copyWith(status: MedicalReportStatus.loading));

    try {
      final Response response =
          await repository.getMedicalReport(context: context);
      final model = MedicalReportResponseModel.fromJson(response.data);

      emit(state.copyWith(
        status: MedicalReportStatus.loaded,
        reports: model.data ?? [],
      ));
    } on ApiException catch (e) {
      emit(state.copyWith(
        status: MedicalReportStatus.error,
        error: e.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: MedicalReportStatus.error,
        error: e.toString(),
      ));
    }
  }
}
