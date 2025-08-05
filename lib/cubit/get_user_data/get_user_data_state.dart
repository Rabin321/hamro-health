part of 'get_user_data_cubit.dart';

enum GetUserDataStatus { initial, loading, loaded, loadingError }

class GetUserDataState extends Equatable {
  final GetUserDataStatus status;
  final String error;
  final GetUserDataResponseModel? userData;

  const GetUserDataState({
    required this.status,
    required this.error,
    required this.userData,
  });

  GetUserDataState copywith({
    GetUserDataStatus? status,
    String? error,
    GetUserDataResponseModel? userData,
  }) {
    return GetUserDataState(
      status: status ?? this.status,
      error: error ?? this.error,
      userData: userData ?? this.userData,
    );
  }

  @override
  List<Object?> get props => [status, error, userData];
}
