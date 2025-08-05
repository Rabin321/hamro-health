// To parse this JSON data, do
//
//     final getAllChildDataResponseModel = getAllChildDataResponseModelFromJson(jsonString);

import 'dart:convert';

GetAllChildDataResponseModel getAllChildDataResponseModelFromJson(String str) =>
    GetAllChildDataResponseModel.fromJson(json.decode(str));

String getAllChildDataResponseModelToJson(GetAllChildDataResponseModel data) =>
    json.encode(data.toJson());

class GetAllChildDataResponseModel {
  bool? success;
  List<Datum>? data;

  GetAllChildDataResponseModel({
    this.success,
    this.data,
  });

  factory GetAllChildDataResponseModel.fromJson(Map<String, dynamic> json) =>
      GetAllChildDataResponseModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  String? title;
  String? type;
  int? formId;
  int? formDetailId;
  int? isCount;
  String? defaultTimeFrame;
  String? viewType;
  dynamic filters;
  int? allowDynamicDate;
  dynamic categoryColumn;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  dynamic excludeOptionId;
  String? dataType;

  Datum({
    this.id,
    this.title,
    this.type,
    this.formId,
    this.formDetailId,
    this.isCount,
    this.defaultTimeFrame,
    this.viewType,
    this.filters,
    this.allowDynamicDate,
    this.categoryColumn,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.excludeOptionId,
    this.dataType,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        title: json["title"],
        type: json["type"],
        formId: json["form_id"],
        formDetailId: json["form_detail_id"],
        isCount: json["is_count"],
        defaultTimeFrame: json["default_time_frame"],
        viewType: json["view_type"],
        filters: json["filters"],
        allowDynamicDate: json["allow_dynamic_date"],
        categoryColumn: json["category_column"],
        deletedAt: json["deleted_at"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        excludeOptionId: json["exclude_option_id"],
        dataType: json["data_type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "type": type,
        "form_id": formId,
        "form_detail_id": formDetailId,
        "is_count": isCount,
        "default_time_frame": defaultTimeFrame,
        "view_type": viewType,
        "filters": filters,
        "allow_dynamic_date": allowDynamicDate,
        "category_column": categoryColumn,
        "deleted_at": deletedAt,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "exclude_option_id": excludeOptionId,
        "data_type": dataType,
      };
}
