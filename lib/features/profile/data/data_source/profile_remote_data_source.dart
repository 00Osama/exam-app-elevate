import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';

abstract interface class ProfileRemoteDataSource {
  Future<BaseResponse<ProfileData>> getProfileData(String token);
  Future<BaseResponse<ProfileData>> updateProfile(
    String token,
    ProfileData newProfileData,
  );
}
