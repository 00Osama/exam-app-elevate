import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/data_source/local/profile_loca_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/data_source/remote/profile_remote_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_new_token_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/repos/profile_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileDataRepoImpl implements ProfileRepo {
  ProfileDataRepoImpl(
    this.profileRemoteDataSource,
    this.profileLocalDataSource,
  );
  final ProfileRemoteDataSource profileRemoteDataSource;
  final ProfileLocalDataSource profileLocalDataSource;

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
        await profileLocalDataSource.clearToken();
        await profileLocalDataSource.clearRememberMe();
        return SuccessBaseResponse<void>(data: null);
      case ErrorBaseResponse<void>():
        return ErrorBaseResponse<void>.fromErrorMsg(response.errMessage);
    }
  }

  @override
  Future<BaseResponse<ChangePasswordNewTokenResponse>> changePassword(
    ChangePasswordRequestModel changePassword,
  ) async {
    final response = await profileRemoteDataSource.changePassword(
      changePassword,
    );
    switch (response) {
      case SuccessBaseResponse<ChangePasswordNewTokenResponse>():
        profileLocalDataSource.updateToken(response.data.token);
        return SuccessBaseResponse<ChangePasswordNewTokenResponse>(
          data: response.data,
        );
      case ErrorBaseResponse<ChangePasswordNewTokenResponse>():
        return ErrorBaseResponse<ChangePasswordNewTokenResponse>.fromErrorMsg(
          response.errMessage,
        );
    }
  }

  @override
  Future<BaseResponse<ProfileEntity>> updateProfile(
    ProfileData newProfileData,
  ) async {
    final response = await profileRemoteDataSource.updateProfile(
      newProfileData.user,
    );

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
