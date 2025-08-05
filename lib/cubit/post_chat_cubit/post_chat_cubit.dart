import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hamrohealth/app/api_exceptions.dart';
import 'package:hamrohealth/repositories/post_chat_repositry.dart';

part 'post_chat_state.dart';

class PostChatCubit extends Cubit<PostChatState> {
  final PostChatRepository repository;

  PostChatCubit(this.repository)
      : super(const PostChatState(status: PostChatStatus.initial, error: ""));

  void postChat({
    required String respondentId,
    required String parentName,
    required String parentEmail,
    required String parentPhone,
    required String message,
    required BuildContext context,
  }) async {
    emit(state.copyWith(status: PostChatStatus.loggingIn));

    try {
      final response = await repository.postChat(
        context: context,
        respondentId: respondentId,
        parentName: parentName,
        parentEmail: parentEmail,
        parentPhone: parentPhone,
        message: message,
      );

      emit(state.copyWith(
        status: PostChatStatus.loggedIn,
      ));
    } on ApiException catch (e) {
      emit(
          state.copyWith(status: PostChatStatus.logginError, error: e.message));
    } catch (e) {
      emit(state.copyWith(
          status: PostChatStatus.logginError,
          error: "Unexpected error occurred"));
    }
  }
}
