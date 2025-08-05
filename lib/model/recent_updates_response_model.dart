// To parse this JSON data, do
//
//     final recentUpdatesResponseModel = recentUpdatesResponseModelFromJson(jsonString);

import 'dart:convert';

RecentUpdatesResponseModel recentUpdatesResponseModelFromJson(String str) =>
    RecentUpdatesResponseModel.fromJson(json.decode(str));

String recentUpdatesResponseModelToJson(RecentUpdatesResponseModel data) =>
    json.encode(data.toJson());

class RecentUpdatesResponseModel {
  String? status;
  List<Datum>? data;

  RecentUpdatesResponseModel({
    this.status,
    this.data,
  });

  factory RecentUpdatesResponseModel.fromJson(Map<String, dynamic> json) =>
      RecentUpdatesResponseModel(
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
  String? type;
  int? id;
  String? description;
  DateTime? date;

  Datum({
    this.type,
    this.id,
    this.description,
    this.date,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        type: json["type"],
        id: json["id"],
        description: json["description"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "id": id,
        "description": description,
        "date": date?.toIso8601String(),
      };
}
