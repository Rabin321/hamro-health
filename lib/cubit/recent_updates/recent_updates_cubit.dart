import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_exceptions.dart';
import 'package:hamrohealth/model/recent_updates_response_model.dart';
import 'package:hamrohealth/repositories/recent_updates_repository.dart';

part 'recent_updates_state.dart';

class RecentUpdatesCubit extends Cubit<RecentUpdatesState> {
  final RecentUpdatesRepository repository;

  RecentUpdatesCubit(this.repository)
      : super(const RecentUpdatesState(
          status: RecentUpdatesStatus.initial,
          error: '',
          updates: [],
        ));

  Future<void> fetchRecentUpdates({required BuildContext context}) async {
    emit(state.copyWith(status: RecentUpdatesStatus.loading, error: ''));

    try {
      final Response response =
          await repository.fetchRecentUpdates(context: context);
      final RecentUpdatesResponseModel responseModel =
          RecentUpdatesResponseModel.fromJson(response.data);

      emit(state.copyWith(
        status: RecentUpdatesStatus.loaded,
        updates: responseModel.data ?? [],
      ));
    } on ApiException catch (e) {
      emit(state.copyWith(
        status: RecentUpdatesStatus.error,
        error: e.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: RecentUpdatesStatus.error,
        error: e.toString(),
      ));
    }
  }
}
