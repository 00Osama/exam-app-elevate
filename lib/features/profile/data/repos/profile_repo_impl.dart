import 'dart:developer';

import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/core/constants/app_storage_keys.dart';
import 'package:exam_app_elevate/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/repos/profile_repo.dart';
import 'package:exam_app_elevate/features/auth/login/data/data_sources/local/sign_in_local_data_source.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileDataRepoImpl implements ProfileRepo {
  ProfileDataRepoImpl(this.profileRemoteDataSource, this.signInLocalDataSource);
  final ProfileRemoteDataSource profileRemoteDataSource;
  final SignInLocalDataSource signInLocalDataSource;

  @override
  Future<BaseResponse<ProfileEntity>> getProfileData() async {
    final response = await profileRemoteDataSource.getProfileData();
    switch (response) {
      case SuccessBaseResponse<ProfileData>():
        return SuccessBaseResponse<ProfileEntity>(
          data: mapProfileDataToEntity(response.data),
        );
      case ErrorBaseResponse<ProfileData>():
        return ErrorBaseResponse<ProfileEntity>.fromErrorMsg(
          response.errMessage,
        );
    }
  }

  @override
  Future<BaseResponse<void>> logout() async {
    final response = await profileRemoteDataSource.logout();
    switch (response) {
      case SuccessBaseResponse<void>():
        await _clearToken();
        return SuccessBaseResponse<void>(data: null);
      case ErrorBaseResponse<void>():
        return ErrorBaseResponse<void>.fromErrorMsg(response.errMessage);
    }
  }

  Future<void> _clearToken() async {
    final FlutterSecureStorage storage = FlutterSecureStorage();
    await storage.delete(key: StorageKeys.token);
    await storage.delete(key: StorageKeys.rememberMe);
  }

  @override
  Future<BaseResponse<void>> changePassword(
    ChangePasswordRequestModel changePassword,
  ) {
    return profileRemoteDataSource.changePassword(changePassword);
  }

  @override
  Future<BaseResponse<ProfileEntity>> updateProfile(
    ProfileData newProfileData,
  ) async {
    final response = await profileRemoteDataSource.updateProfile(
      newProfileData.user,
    );

    log('updateProfile response: $response');

    switch (response) {
      case SuccessBaseResponse<ProfileData>():
        return SuccessBaseResponse<ProfileEntity>(
          data: mapProfileDataToEntity(response.data),
        );
      case ErrorBaseResponse<ProfileData>():
        return ErrorBaseResponse<ProfileEntity>.fromErrorMsg(
          response.errMessage,
        );
    }
  }
}
