import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_new_token_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/use_cases/change_password_use_case.dart';
import 'package:exam_app_elevate/features/profile/domain/use_cases/get_profile_data_use_case.dart';
import 'package:exam_app_elevate/features/profile/domain/use_cases/logout_use_case.dart';
import 'package:exam_app_elevate/features/profile/domain/use_cases/update_profile_use_case.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_intent.dart';
import 'package:exam_app_elevate/features/profile/presentation/view_model/profile_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileCubit extends Cubit<ProfileStates> {
  ProfileCubit(
    this._getProfileDataUseCase,
    this._updateProfileUseCase, {
    required this._logoutUseCase,
    required this._changePasswordUseCase,
  }) : super(const ProfileStates());

  final GetProfileDataUseCase _getProfileDataUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;
  final LogoutUseCase _logoutUseCase;
  final ChangePasswordUseCase _changePasswordUseCase;

  Future<void> handleIntent(ProfileIntent intent) async {
    switch (intent) {
      case GetProfileDataIntent():
        await _getProfileData();
      case UpdateProfileIntent():
        await _updateProfile(intent.profileData);
      case LogoutIntent():
        await _logout();
      case ChangePasswordIntent():
        await _changePassword(intent.changePassword);
    }
  }

  Future<void> _changePassword(
    ChangePasswordRequestModel changePassword,
  ) async {
    if (state.changePassword.isLoading) return;

    emit(
      state.copyWith(
        changePassword: state.changePassword.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );

    final response = await _changePasswordUseCase.changePassword(
      changePassword,
    );
    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<ChangePasswordNewTokenResponse>():
        emit(
          state.copyWith(
            changePassword: state.changePassword.copyWith(
              isLoading: false,
              clearError: true,
            ),
          ),
        );
      case ErrorBaseResponse<ChangePasswordNewTokenResponse>():
        emit(
          state.copyWith(
            changePassword: state.changePassword.copyWith(
              isLoading: false,
              errMsg: response.errMessage,
            ),
          ),
        );
    }
  }

  Future<void> _getProfileData() async {
    if (state.profileData.isLoading) return;

    emit(
      state.copyWith(
        profileData: state.profileData.copyWith(isLoading: true, errMsg: null),
      ),
    );

    final response = await _getProfileDataUseCase.getProfileData();
    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            profileData: state.profileData.copyWith(
              isLoading: false,
              data: response.data,
              clearError: true,
            ),
          ),
        );
      case ErrorBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            profileData: state.profileData.copyWith(
              isLoading: false,
              errMsg: response.errMessage,
            ),
          ),
        );
    }
  }

  Future<void> _logout() async {
    if (state.logout.isLoading) return;

    emit(
      state.copyWith(
        logout: state.logout.copyWith(isLoading: true, errMsg: null),
      ),
    );

    final response = await _logoutUseCase.logout();

    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<void>():
        emit(
          state.copyWith(
            logout: state.logout.copyWith(isLoading: false, clearError: true),
          ),
        );
      case ErrorBaseResponse<void>():
        emit(
          state.copyWith(
            logout: state.logout.copyWith(
              isLoading: false,
              errMsg: response.errMessage,
            ),
          ),
        );
    }
  }

  Future<void> _updateProfile(ProfileData profileData) async {
    if (state.updateProfileData.isLoading) return;

    emit(
      state.copyWith(
        updateProfileData: state.updateProfileData.copyWith(
          isLoading: true,
          errMsg: null,
        ),
      ),
    );

    final response = await _updateProfileUseCase.updateProfile(profileData);

    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            updateProfileData: state.updateProfileData.copyWith(
              isLoading: false,
              data: response.data,
              clearError: true,
            ),
            profileData: state.profileData.copyWith(
              data: response.data,
              clearError: true,
            ),
          ),
        );
      case ErrorBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            updateProfileData: state.updateProfileData.copyWith(
              isLoading: false,
              errMsg: response.errMessage,
            ),
          ),
        );
    }
  }
}

typedef ProfileViewModel = ProfileCubit;
