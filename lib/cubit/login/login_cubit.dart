import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hamrohealth/app/api_exceptions.dart';
import 'package:hamrohealth/model/login_response_model.dart';
import 'package:hamrohealth/repositories/login_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepository repository;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  LoginCubit(this.repository)
      : super(const LoginState(status: LoginStatus.initial, error: ""));

  void login({
    required String type,
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    emit(state.copyWith(status: LoginStatus.loggingIn));

    try {
      final response = await repository.login(
        context: context,
        type: type,
        email: email,
        password: password,
      );

      final loginResponse = LoginResponseModel.fromJson(response.data);

      final data = loginResponse.user;
      final token = loginResponse.token;

      if (data == null || token == null) {
        throw ApiException("Invalid response from server");
      }

      // Save to secure storage
      await secureStorage.write(
          key: 'userId', value: data.id?.toString() ?? "");
      await secureStorage.write(key: 'token', value: token);
      await secureStorage.write(key: 'name', value: data.name ?? "");
      await secureStorage.write(key: 'useremail', value: data.email ?? "");
      await secureStorage.write(key: 'id', value: data.id?.toString() ?? "");

      log("Saved From login cubit:");
      log("User ID saved: ${data.id}");
      log("Access Token Saved: $token");
      log("Name saved: ${data.name}");
      log("Email saved: ${data.email}");
      log("User ID saved: ${data.id}");

      emit(state.copyWith(
        status: LoginStatus.loggedIn,
        data: data,
        token: token,
      ));
    } on ApiException catch (e) {
      emit(state.copyWith(status: LoginStatus.logginError, error: e.message));
    } catch (e) {
      emit(state.copyWith(
          status: LoginStatus.logginError, error: "Unexpected error occurred"));
    }
  }
}
