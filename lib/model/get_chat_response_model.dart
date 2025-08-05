// To parse this JSON data, do
//
//     final getChatResponseModel = getChatResponseModelFromJson(jsonString);

import 'dart:convert';

List<GetChatResponseModel> getChatResponseModelFromJson(String str) =>
    List<GetChatResponseModel>.from(
        json.decode(str).map((x) => GetChatResponseModel.fromJson(x)));

String getChatResponseModelToJson(List<GetChatResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetChatResponseModel {
  int? id;
  int? respondentId;
  String? parentName;
  String? parentEmail;
  String? parentPhone;
  String? message;
  dynamic deletedAt;
  int? seen;
  String? createdAt;
  String? updatedAt;
  dynamic reply;
  dynamic repliedBy;
  dynamic repliedAt;

  GetChatResponseModel({
    this.id,
    this.respondentId,
    this.parentName,
    this.parentEmail,
    this.parentPhone,
    this.message,
    this.deletedAt,
    this.seen,
    this.createdAt,
    this.updatedAt,
    this.reply,
    this.repliedBy,
    this.repliedAt,
  });

  factory GetChatResponseModel.fromJson(Map<String, dynamic> json) =>
      GetChatResponseModel(
        id: json["id"],
        respondentId: json["respondent_id"],
        parentName: json["parent_name"],
        parentEmail: json["parent_email"],
        parentPhone: json["parent_phone"],
        message: json["message"],
        deletedAt: json["deleted_at"],
        seen: json["seen"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        reply: json["reply"],
        repliedBy: json["replied_by"],
        repliedAt: json["replied_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "respondent_id": respondentId,
        "parent_name": parentName,
        "parent_email": parentEmail,
        "parent_phone": parentPhone,
        "message": message,
        "deleted_at": deletedAt,
        "seen": seen,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "reply": reply,
        "replied_by": repliedBy,
        "replied_at": repliedAt,
      };
}
