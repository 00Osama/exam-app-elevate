import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';

sealed class ProfileIntent {}

class GetProfileDataIntent extends ProfileIntent {}

class LogoutIntent extends ProfileIntent {}

class UpdateProfileIntent extends ProfileIntent {
  UpdateProfileIntent(this.profileData);

  final ProfileData profileData;
}
