import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';

abstract interface class ProfileRemoteDataSource {
  Future<BaseResponse<ProfileData>> getProfileData();
  Future<BaseResponse<void>> logout();
  Future<BaseResponse<ProfileData>> updateProfile(ProfileData newProfileData);
}
