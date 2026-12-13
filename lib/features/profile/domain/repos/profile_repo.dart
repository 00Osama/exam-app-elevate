import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';

abstract interface class GetProfileDataRepo {
  Future<BaseResponse<ProfileEntity>> getProfileData(String token);
  Future<BaseResponse<ProfileEntity>> updateProfile(
    String token,
    ProfileData newProfileData,
  );
}
