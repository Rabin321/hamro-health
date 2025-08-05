// get_child_profile_cubit.dart

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_exceptions.dart';
import 'package:hamrohealth/model/get_child_profile_response_model.dart';
import 'package:hamrohealth/repositories/get_child_profile_repository.dart';

part 'get_child_profile_state.dart';

class GetChildProfileCubit extends Cubit<GetChildProfileState> {
  final GetChildProfileRepository repository;

  GetChildProfileCubit(this.repository)
      : super(const GetChildProfileState(
          status: GetChildProfileStatus.initial,
          error: '',
          childProfile: null,
        ));

  Future<void> fetchChildProfile(
      {required BuildContext context, required int id}) async {
    emit(state.copyWith(status: GetChildProfileStatus.loading, error: ''));

    try {
      final Response response =
          await repository.fetchChildProfile(context: context, id: id);

      final GetChildProfileResponseModel responseModel =
          GetChildProfileResponseModel.fromJson(response.data);

      emit(state.copyWith(
        status: GetChildProfileStatus.loaded,
        childProfile: responseModel,
      ));
    } on ApiException catch (e) {
      emit(state.copyWith(
        status: GetChildProfileStatus.error,
        error: e.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: GetChildProfileStatus.error,
        error: e.toString(),
      ));
    }
  }
}
