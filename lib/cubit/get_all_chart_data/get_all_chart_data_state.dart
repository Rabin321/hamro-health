part of 'get_all_chart_data_cubit.dart';

enum GetAllChildDataStatus { initial, loading, loaded, error }

class GetAllChildDataState extends Equatable {
  final GetAllChildDataStatus status;
  final String error;
  final GetAllChildDataResponseModel? AllChildData;

  const GetAllChildDataState({
    required this.status,
    required this.error,
    required this.AllChildData,
  });

  GetAllChildDataState copyWith({
    GetAllChildDataStatus? status,
    String? error,
    GetAllChildDataResponseModel? AllChildData,
  }) {
    return GetAllChildDataState(
      status: status ?? this.status,
      error: error ?? this.error,
      AllChildData: AllChildData ?? this.AllChildData,
    );
  }

  @override
  List<Object?> get props => [status, error, AllChildData];
}
