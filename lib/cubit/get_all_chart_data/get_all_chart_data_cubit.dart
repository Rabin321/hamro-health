import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_exceptions.dart';
import 'package:hamrohealth/model/get_all_chart_data_response_model.dart';
import 'package:hamrohealth/repositories/get_all_child_data_repository.dart';

part 'get_all_chart_data_state.dart';

class GetAllChildDataCubit extends Cubit<GetAllChildDataState> {
  final GetAllChildDataRepository repository;

  GetAllChildDataCubit(this.repository)
      : super(const GetAllChildDataState(
          status: GetAllChildDataStatus.initial,
          error: '',
          AllChildData: null,
        ));

  Future<void> fetchAllChildData({required BuildContext context}) async {
    emit(state.copyWith(status: GetAllChildDataStatus.loading, error: ''));

    try {
      final Response response =
          await repository.fetchAllChildData(context: context);

      final GetAllChildDataResponseModel responseModel =
          GetAllChildDataResponseModel.fromJson(response.data);

      emit(state.copyWith(
        status: GetAllChildDataStatus.loaded,
        AllChildData: responseModel,
      ));
    } on ApiException catch (e) {
      emit(state.copyWith(
        status: GetAllChildDataStatus.error,
        error: e.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: GetAllChildDataStatus.error,
        error: e.toString(),
      ));
    }
  }
}
