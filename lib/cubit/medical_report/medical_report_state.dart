part of 'medical_report_cubit.dart';

enum MedicalReportStatus { initial, loading, loaded, error }

class MedicalReportState extends Equatable {
  final MedicalReportStatus status;
  final List<Datum> reports;
  final String error;

  const MedicalReportState({
    required this.status,
    required this.reports,
    required this.error,
  });

  MedicalReportState copyWith({
    MedicalReportStatus? status,
    List<Datum>? reports,
    String? error,
  }) {
    return MedicalReportState(
      status: status ?? this.status,
      reports: reports ?? this.reports,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, reports, error];
}
