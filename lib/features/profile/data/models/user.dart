import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  @JsonKey(name: "_id", defaultValue: "", includeToJson: false)
  final String? id;
  @JsonKey(name: "username", defaultValue: "")
  final String username;
  @JsonKey(name: "firstName", defaultValue: "")
  final String firstName;
  @JsonKey(name: "lastName", defaultValue: "")
  final String lastName;
  @JsonKey(name: "email", defaultValue: "")
  final String email;
  @JsonKey(name: "phone", defaultValue: "")
  final String phone;
  @JsonKey(name: "role", defaultValue: "", includeToJson: false)
  final String? role;
  @JsonKey(name: "isVerified", defaultValue: false, includeToJson: false)
  final bool? isVerified;
  @JsonKey(name: "createdAt", includeToJson: false)
  final DateTime? createdAt;
  @JsonKey(name: "passwordChangedAt", includeToJson: false)
  final DateTime? passwordChangedAt;

  User({
    this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.role,
    this.isVerified,
    this.createdAt,
    this.passwordChangedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
