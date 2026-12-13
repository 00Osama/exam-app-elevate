import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';

class ProfileEntity {
  final String id;
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String role;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime passwordChangedAt;

  const ProfileEntity({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.role,
    required this.isVerified,
    required this.createdAt,
    required this.passwordChangedAt,
  });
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
