part of 'login_cubit.dart';

enum LoginStatus {
  initial,
  loggingIn,
  loggedIn,
  logginError,
}

class LoginState extends Equatable {
  const LoginState({
    required this.status,
    required this.error,
    this.data,
    this.token,
  });

  final LoginStatus status;
  final String error;
  final User? data;
  final String? token;

  LoginState copyWith({
    LoginStatus? status,
    String? error,
    User? data,
    String? token,
  }) {
    return LoginState(
      status: status ?? this.status,
      error: error ?? this.error,
      data: data ?? this.data,
      token: token ?? this.token,
    );
  }

  @override
  List<Object?> get props => [status, error, data, token];
}
