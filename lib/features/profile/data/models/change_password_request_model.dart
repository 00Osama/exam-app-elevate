// To parse this JSON data, do
//
//     final changePasswordRequestModel = changePasswordRequestModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';

import 'dart:convert';

part 'change_password_request_model.g.dart';

ChangePasswordRequestModel changePasswordRequestModelFromJson(String str) =>
    ChangePasswordRequestModel.fromJson(json.decode(str));

String changePasswordRequestModelToJson(ChangePasswordRequestModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class ChangePasswordRequestModel {
  @JsonKey(name: "oldPassword")
  final String oldPassword;
  @JsonKey(name: "password")
  final String password;
  @JsonKey(name: "rePassword")
  final String rePassword;

  ChangePasswordRequestModel({
    required this.oldPassword,
    required this.password,
    required this.rePassword,
  });

  factory ChangePasswordRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangePasswordRequestModelToJson(this);
}
