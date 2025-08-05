part of 'recent_updates_cubit.dart';

enum RecentUpdatesStatus { initial, loading, loaded, error }

class RecentUpdatesState extends Equatable {
  final RecentUpdatesStatus status;
  final String error;
  final List<Datum>? updates;

  const RecentUpdatesState({
    required this.status,
    required this.error,
    required this.updates,
  });

  RecentUpdatesState copyWith({
    RecentUpdatesStatus? status,
    String? error,
    List<Datum>? updates,
  }) {
    return RecentUpdatesState(
      status: status ?? this.status,
      error: error ?? this.error,
      updates: updates ?? this.updates,
    );
  }

  @override
  List<Object?> get props => [status, error, updates];
}
