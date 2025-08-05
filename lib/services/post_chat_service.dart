import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_constants.dart';
import 'package:hamrohealth/app/api_helpers.dart';
import 'package:hamrohealth/repositories/login_repository.dart';
import 'package:hamrohealth/repositories/post_chat_repositry.dart';

class PostChatService implements PostChatRepository {
  @override
  Future<Response> postChat(
      {required String respondentId,
      required String parentName,
      required String parentEmail,
      required String parentPhone,
      required String message,
      required BuildContext context}) async {
    final Response response = await ApiHelpers.post(
        context: context,
        path: ApiConstants.postChat,
        body: {
          "respondent_id": respondentId,
          "parent_name": parentName,
          "parent_email": parentEmail,
          "parent_phone": parentPhone,
          "message": message
        });
    log("pathh from post chat service is ${ApiConstants.postChat}");
    return response;
  }
}
