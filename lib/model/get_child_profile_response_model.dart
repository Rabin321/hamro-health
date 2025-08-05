// To parse this JSON data, do
//
//     final getChildProfileResponseModel = getChildProfileResponseModelFromJson(jsonString);

import 'dart:convert';

GetChildProfileResponseModel getChildProfileResponseModelFromJson(String str) =>
    GetChildProfileResponseModel.fromJson(json.decode(str));

String getChildProfileResponseModelToJson(GetChildProfileResponseModel data) =>
    json.encode(data.toJson());

class GetChildProfileResponseModel {
  String? message;
  Data? data;

  GetChildProfileResponseModel({
    this.message,
    this.data,
  });

  factory GetChildProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      GetChildProfileResponseModel(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  Child? child;
  dynamic medicalInfo;
  List<Medicine>? medicines;
  List<dynamic>? documents;

  Data({
    this.child,
    this.medicalInfo,
    this.medicines,
    this.documents,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        child: json["child"] == null ? null : Child.fromJson(json["child"]),
        medicalInfo: json["medical_info"],
        medicines: json["medicines"] == null
            ? []
            : List<Medicine>.from(
                json["medicines"]!.map((x) => Medicine.fromJson(x))),
        documents: json["documents"] == null
            ? []
            : List<dynamic>.from(json["documents"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "child": child?.toJson(),
        "medical_info": medicalInfo,
        "medicines": medicines == null
            ? []
            : List<dynamic>.from(medicines!.map((x) => x.toJson())),
        "documents": documents == null
            ? []
            : List<dynamic>.from(documents!.map((x) => x)),
      };
}

class Child {
  int? id;
  int? userId;
  int? schoolId;
  String? fullName;
  String? dob;
  String? emergencyContactNumber;
  String? createdAt;
  String? updatedAt;

  Child({
    this.id,
    this.userId,
    this.schoolId,
    this.fullName,
    this.dob,
    this.emergencyContactNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory Child.fromJson(Map<String, dynamic> json) => Child(
        id: json["id"],
        userId: json["user_id"],
        schoolId: json["school_id"],
        fullName: json["full_name"],
        dob: json["dob"],
        emergencyContactNumber: json["emergency_contact_number"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "school_id": schoolId,
        "full_name": fullName,
        "dob": dob,
        "emergency_contact_number": emergencyContactNumber,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class Medicine {
  int? id;
  int? childId;
  String? medicineName;
  String? dosage;
  String? frequency;
  String? duration;
  String? nextDoseDue;
  String? status;
  String? createdAt;
  String? updatedAt;

  Medicine({
    this.id,
    this.childId,
    this.medicineName,
    this.dosage,
    this.frequency,
    this.duration,
    this.nextDoseDue,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) => Medicine(
        id: json["id"],
        childId: json["child_id"],
        medicineName: json["medicine_name"],
        dosage: json["dosage"],
        frequency: json["frequency"],
        duration: json["duration"],
        nextDoseDue: json["next_dose_due"],
        status: json["status"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "child_id": childId,
        "medicine_name": medicineName,
        "dosage": dosage,
        "frequency": frequency,
        "duration": duration,
        "next_dose_due": nextDoseDue,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
