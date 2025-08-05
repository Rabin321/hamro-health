// To parse this JSON data, do
//
//     final getUserDataResponseModel = getUserDataResponseModelFromJson(jsonString);

import 'dart:convert';

GetUserDataResponseModel getUserDataResponseModelFromJson(String str) =>
    GetUserDataResponseModel.fromJson(json.decode(str));

String getUserDataResponseModelToJson(GetUserDataResponseModel data) =>
    json.encode(data.toJson());

class GetUserDataResponseModel {
  int? id;
  String? slug;
  int? userId;
  String? name;
  String? email;
  dynamic emailVerifiedAt;
  dynamic phoneNumber;
  dynamic otpCreatedAt;
  dynamic otpCode;
  int? otpAttempts;
  dynamic phoneNumberVerifiedAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  GetUserDataResponseModel({
    this.id,
    this.slug,
    this.userId,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.phoneNumber,
    this.otpCreatedAt,
    this.otpCode,
    this.otpAttempts,
    this.phoneNumberVerifiedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory GetUserDataResponseModel.fromJson(Map<String, dynamic> json) =>
      GetUserDataResponseModel(
        id: json["id"],
        slug: json["slug"],
        userId: json["user_id"],
        name: json["name"],
        email: json["email"],
        emailVerifiedAt: json["email_verified_at"],
        phoneNumber: json["phone_number"],
        otpCreatedAt: json["otp_created_at"],
        otpCode: json["otp_code"],
        otpAttempts: json["otp_attempts"],
        phoneNumberVerifiedAt: json["phone_number_verified_at"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "slug": slug,
        "user_id": userId,
        "name": name,
        "email": email,
        "email_verified_at": emailVerifiedAt,
        "phone_number": phoneNumber,
        "otp_created_at": otpCreatedAt,
        "otp_code": otpCode,
        "otp_attempts": otpAttempts,
        "phone_number_verified_at": phoneNumberVerifiedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
