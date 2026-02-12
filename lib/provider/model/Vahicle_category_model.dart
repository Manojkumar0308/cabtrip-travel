import 'Data.dart';
import 'dart:convert';

VahicleCategoryModel vahicleCategoryModelFromJson(String str) => VahicleCategoryModel.fromJson(json.decode(str));
String vahicleCategoryModelToJson(VahicleCategoryModel data) => json.encode(data.toJson());
class VahicleCategoryModel {
  VahicleCategoryModel({
      this.status, 
      this.data, 
      this.message,});

  VahicleCategoryModel.fromJson(dynamic json) {
    status = json['status'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Data.fromJson(v));
      });
    }
    message = json['message'];
  }
  bool? status;
  List<Data>? data;
  String? message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    map['message'] = message;
    return map;
  }

}