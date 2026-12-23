// To parse this JSON data, do
//
//     final changePasswordNewTokenResponse = changePasswordNewTokenResponseFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';

import 'dart:convert';

part 'change_password_new_token_response.g.dart';

ChangePasswordNewTokenResponse changePasswordNewTokenResponseFromJson(
  String str,
) => ChangePasswordNewTokenResponse.fromJson(json.decode(str));

String changePasswordNewTokenResponseToJson(
  ChangePasswordNewTokenResponse data,
) => json.encode(data.toJson());

@JsonSerializable()
class ChangePasswordNewTokenResponse {
  @JsonKey(name: "message")
  final String message;
  @JsonKey(name: "token")
  final String token;

  ChangePasswordNewTokenResponse({required this.message, required this.token});

  factory ChangePasswordNewTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordNewTokenResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ChangePasswordNewTokenResponseToJson(this);
}
