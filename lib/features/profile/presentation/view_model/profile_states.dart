import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/Config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';

class ProfileStates extends Equatable {
  final BaseState<ProfileEntity> profileData;
  final BaseState<ProfileEntity> logout;
  final BaseState<ProfileEntity> updateProfileData;

  const ProfileStates({
    this.profileData = const BaseState<ProfileEntity>(),
    this.logout = const BaseState<ProfileEntity>(),
    this.updateProfileData = const BaseState<ProfileEntity>(),
  });

  ProfileStates copyWith({
    BaseState<ProfileEntity>? profileData,
    BaseState<ProfileEntity>? logout,
    BaseState<ProfileEntity>? updateProfileData,
  }) {
    return ProfileStates(
      profileData: profileData ?? this.profileData,
      logout: logout ?? this.logout,
      updateProfileData: updateProfileData ?? this.updateProfileData,
    );
  }

  @override
  List<Object?> get props => [profileData, logout, updateProfileData];
}
