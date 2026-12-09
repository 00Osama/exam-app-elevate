// To parse this JSON data, do
//
//     final sendEmailForResetPassword = sendEmailForResetPasswordFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';

import 'dart:convert';

part 'send_email_for_reset_password.g.dart';

SendEmailForResetPassword sendEmailForResetPasswordFromJson(String str) =>
    SendEmailForResetPassword.fromJson(json.decode(str));

String sendEmailForResetPasswordToJson(SendEmailForResetPassword data) =>
    json.encode(data.toJson());

@JsonSerializable()
class SendEmailForResetPassword {
  @JsonKey(name: "email")
  final String email;

  SendEmailForResetPassword({required this.email});

  factory SendEmailForResetPassword.fromJson(Map<String, dynamic> json) =>
      _$SendEmailForResetPasswordFromJson(json);

  Map<String, dynamic> toJson() => _$SendEmailForResetPasswordToJson(this);
}
