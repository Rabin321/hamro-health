// To parse this JSON data, do
//
//     final medicalReportResponseModel = medicalReportResponseModelFromJson(jsonString);

import 'dart:convert';

MedicalReportResponseModel medicalReportResponseModelFromJson(String str) =>
    MedicalReportResponseModel.fromJson(json.decode(str));

String medicalReportResponseModelToJson(MedicalReportResponseModel data) =>
    json.encode(data.toJson());

class MedicalReportResponseModel {
  String? status;
  List<Datum>? data;

  MedicalReportResponseModel({
    this.status,
    this.data,
  });

  factory MedicalReportResponseModel.fromJson(Map<String, dynamic> json) =>
      MedicalReportResponseModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  DateTime? reportDate;
  String? medicalCondition;
  String? allergies;
  dynamic medications;
  dynamic vaccinations;
  String? doctorName;
  String? status;
  DateTime? createdAt;

  Datum({
    this.reportDate,
    this.medicalCondition,
    this.allergies,
    this.medications,
    this.vaccinations,
    this.doctorName,
    this.status,
    this.createdAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        reportDate: json["report_date"] == null
            ? null
            : DateTime.parse(json["report_date"]),
        medicalCondition: json["medical_condition"],
        allergies: json["allergies"],
        medications: json["medications"],
        vaccinations: json["vaccinations"],
        doctorName: json["doctor_name"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "report_date": reportDate?.toIso8601String(),
        "medical_condition": medicalCondition,
        "allergies": allergies,
        "medications": medications,
        "vaccinations": vaccinations,
        "doctor_name": doctorName,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
      };
}
