part of 'post_chat_cubit.dart';

enum PostChatStatus {
  initial,
  loggingIn,
  loggedIn,
  logginError,
}

class PostChatState extends Equatable {
  const PostChatState({
    required this.status,
    required this.error,
  });

  final PostChatStatus status;
  final String error;

  PostChatState copyWith({
    PostChatStatus? status,
    String? error,
  }) {
    return PostChatState(
      status: status ?? this.status,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, error];
}
