import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/domain/entity/profile_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/repos/profile_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileDataRepoImpl implements ProfileRepo {
  ProfileDataRepoImpl(this.profileRemoteDataSource);
  final ProfileRemoteDataSource profileRemoteDataSource;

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
  Future<BaseResponse<ProfileEntity>> updateProfile(
    ProfileData newProfileData,
  ) async {
    final response = await profileRemoteDataSource.updateProfile(
      newProfileData,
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
