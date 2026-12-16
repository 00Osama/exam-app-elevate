// To parse this JSON data, do
//
//     final getProfileData = getProfileDataFromJson(jsonString);

import 'package:exam_app_elevate/features/profile/data/models/user.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import 'dart:convert';

part 'profile_data.g.dart';

ProfileData getProfileDataFromJson(String str) =>
    ProfileData.fromJson(json.decode(str));

String getProfileDataToJson(ProfileData data) => json.encode(data.toJson());

@JsonSerializable()
class ProfileData {
  @JsonKey(name: "message", defaultValue: "")
  final String message;
  @JsonKey(name: "user")
  final User user;

  ProfileData({required this.message, required this.user});

  factory ProfileData.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileDataToJson(this);
}

ProfileEntity mapProfileDataToEntity(ProfileData profileData) {
  final user = profileData.user;

  return ProfileEntity(
    id: user.id,
    username: user.username,
    firstName: user.firstName,
    lastName: user.lastName,
    email: user.email,
    phone: user.phone,
    role: user.role,
    isVerified: user.isVerified,
    createdAt: user.createdAt,
    passwordChangedAt: user.passwordChangedAt,
  );
}
