import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_new_token_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/data/models/user.dart';

abstract interface class ProfileRemoteDataSource {
  Future<BaseResponse<ProfileData>> getProfileData();
  Future<BaseResponse<void>> logout();
  Future<BaseResponse<ChangePasswordNewTokenResponse>> changePassword(
    ChangePasswordRequestModel changePassword,
  );
  Future<BaseResponse<ProfileData>> updateProfile(User newProfileData);
}
