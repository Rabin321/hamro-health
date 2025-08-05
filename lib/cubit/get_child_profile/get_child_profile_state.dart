part of 'get_child_profile_cubit.dart';

enum GetChildProfileStatus { initial, loading, loaded, error }

class GetChildProfileState extends Equatable {
  final GetChildProfileStatus status;
  final String error;
  final GetChildProfileResponseModel? childProfile;

  const GetChildProfileState({
    required this.status,
    required this.error,
    required this.childProfile,
  });

  GetChildProfileState copyWith({
    GetChildProfileStatus? status,
    String? error,
    GetChildProfileResponseModel? childProfile,
  }) {
    return GetChildProfileState(
      status: status ?? this.status,
      error: error ?? this.error,
      childProfile: childProfile ?? this.childProfile,
    );
  }

  @override
  List<Object?> get props => [status, error, childProfile];
}
