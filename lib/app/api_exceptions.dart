import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:hamrohealth/app/utils/routers_logic/app_routes.dart';

class ApiException implements Exception {
  String message = "";
  int? statusCode;
  dynamic data;

  ApiException(this.message, {this.statusCode, this.data});
  ApiException.emptyResponse() {
    message = "Something went wrong. Please try again later!";
  }

  ApiException.fromDioError(DioError error, BuildContext context) {
    statusCode = error.response?.statusCode;
    data = error.response?.data;

    switch (error.type) {
      case DioErrorType.other:
        message = "Unable to connect to server!";
        break;
      case DioErrorType.cancel:
        message = "Request to server was cancelled";
        break;
      case DioErrorType.connectTimeout:
        message = "Timed out while trying to connect!";
        break;
      case DioErrorType.receiveTimeout:
        message = "Timed out while waiting for data!";
        break;
      case DioErrorType.response:
        message = _handleResponseError(error: error, context: context);
        break;
      case DioErrorType.sendTimeout:
        message = "Timed out while trying to send data!";
        break;
      default:
        message = "Something went wrong. Please try again later!";
        break;
    }
  }

  String _handleResponseError({
    required DioError error,
    required BuildContext context,
  }) {
    final status = error.response!.statusCode ?? 500;

    if (status == 401) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    }

    return _getErrorMessage(
        error: error,
        defaultMessage: "Something went wrong. Please try again later.");
  }

  String _getErrorMessage({
    required DioError error,
    required String defaultMessage,
  }) {
    log("Full error response: ${error.response}");
    final data = error.response?.data;

    if (data == null) return defaultMessage;

    if (data is Map<String, dynamic>) {
      if (data.containsKey("errors") &&
          data["errors"] is Map<String, dynamic>) {
        final errorsMap = data["errors"] as Map<String, dynamic>;
        if (errorsMap.isNotEmpty) {
          final firstKey = errorsMap.keys.first;
          final firstError = errorsMap[firstKey];

          if (firstError is List && firstError.isNotEmpty) {
            return firstError[0].toString();
          } else if (firstError is String) {
            return firstError;
          }
        }
      }

      if (data.containsKey("message") && data["message"] is String) {
        return data["message"];
      }

      if (data.containsKey("error")) {
        if (data["error"] is String) {
          return data["error"];
        } else if (data["error"] is List && data["error"].isNotEmpty) {
          return data["error"][0].toString();
        }
      }
    }

    return defaultMessage;
  }
}
