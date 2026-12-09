// To parse this JSON data, do
//
//     final resetCode = resetCodeFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';

import 'dart:convert';

part 'reset_code.g.dart';

ResetCode resetCodeFromJson(String str) => ResetCode.fromJson(json.decode(str));

String resetCodeToJson(ResetCode data) => json.encode(data.toJson());

@JsonSerializable()
class ResetCode {
  @JsonKey(name: "resetCode")
  final String resetCode;

  ResetCode({required this.resetCode});

  factory ResetCode.fromJson(Map<String, dynamic> json) =>
      _$ResetCodeFromJson(json);

  Map<String, dynamic> toJson() => _$ResetCodeToJson(this);
}
