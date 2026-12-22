import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/Config/base_state/base_state.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';

class ProfileStates extends Equatable {
  final BaseState<ProfileEntity> profileData;
  final BaseState<void> logout;
  final BaseState<ProfileEntity> updateProfileData;
  final BaseState<void> changePassword;

  const ProfileStates({
    this.profileData = const BaseState<ProfileEntity>(),
    this.logout = const BaseState<void>(),
    this.updateProfileData = const BaseState<ProfileEntity>(),
    this.changePassword = const BaseState<void>(),
  });

  ProfileStates copyWith({
    BaseState<ProfileEntity>? profileData,
    BaseState<void>? logout,
    BaseState<ProfileEntity>? updateProfileData,
    BaseState<void>? changePassword,
  }) {
    return ProfileStates(
      profileData: profileData ?? this.profileData,
      logout: logout ?? this.logout,
      changePassword: changePassword ?? this.changePassword,
      updateProfileData: updateProfileData ?? this.updateProfileData,
    );
  }

  @override
  List<Object?> get props => [
    profileData,
    logout,
    updateProfileData,
    changePassword,
  ];
}
