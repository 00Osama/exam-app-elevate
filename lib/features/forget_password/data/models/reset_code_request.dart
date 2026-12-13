// To parse this JSON data, do
//
//     final resetCode = resetCodeFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';

import 'dart:convert';

part 'reset_code_request.g.dart';

ResetCodeRequest resetCodeRequestFromJson(String str) =>
    ResetCodeRequest.fromJson(json.decode(str));

String resetCodeRequestToJson(ResetCodeRequest data) =>
    json.encode(data.toJson());

@JsonSerializable()
class ResetCodeRequest {
  @JsonKey(name: "resetCode")
  final String resetCode;

  ResetCodeRequest({required this.resetCode});

  factory ResetCodeRequest.fromJson(Map<String, dynamic> json) =>
      _$ResetCodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ResetCodeRequestToJson(this);
}
