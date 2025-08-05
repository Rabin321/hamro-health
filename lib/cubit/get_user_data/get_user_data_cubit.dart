import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_exceptions.dart';
import 'package:hamrohealth/model/get_user_data_response_model.dart';
import 'package:hamrohealth/repositories/get_user_data_repository.dart';

part 'get_user_data_state.dart';

class GetUserDataCubit extends Cubit<GetUserDataState> {
  final GetUserDataRepository repository;

  GetUserDataCubit(this.repository)
      : super(const GetUserDataState(
          error: "",
          userData: null,
          status: GetUserDataStatus.initial,
        ));

  Future<void> getUserData({
    required BuildContext context,
  }) async {
    emit(state.copywith(
      status: GetUserDataStatus.loading,
      error: '',
    ));

    try {
      final Response response = await repository.getUserData(context: context);
      final GetUserDataResponseModel userData =
          GetUserDataResponseModel.fromJson(response.data);

      emit(state.copywith(
        userData: userData,
        status: GetUserDataStatus.loaded,
      ));
    } on ApiException catch (e) {
      emit(state.copywith(
        status: GetUserDataStatus.loadingError,
        error: e.message,
      ));
    } catch (e) {
      emit(state.copywith(
        status: GetUserDataStatus.loadingError,
        error: e.toString(),
      ));
    }
  }
}
