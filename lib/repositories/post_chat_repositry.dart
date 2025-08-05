import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

abstract class PostChatRepository {
  const PostChatRepository();

  Future<Response> postChat({
    required String respondentId,
    required String parentName,
    required String parentEmail,
    required String parentPhone,
    required String message,
    required BuildContext context,
  });
}
