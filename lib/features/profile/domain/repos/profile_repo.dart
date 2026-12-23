import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_new_token_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';

abstract interface class ProfileRepo {
  Future<BaseResponse<ProfileEntity>> getProfileData();
  Future<BaseResponse<void>> logout();
  Future<BaseResponse<ChangePasswordNewTokenResponse>> changePassword(
    ChangePasswordRequestModel changePassword,
  );
  Future<BaseResponse<ProfileEntity>> updateProfile(ProfileData newProfileData);
}
