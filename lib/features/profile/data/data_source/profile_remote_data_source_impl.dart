import 'package:exam_app_elevate/Config/api_calls/safe_api_call.dart';
import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/api/api_client.dart';
import 'package:exam_app_elevate/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRemoteDataSource)
class GetProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  GetProfileRemoteDataSourceImpl(this.apiClient);
  final ProfileApiClient apiClient;

  @override
  Future<BaseResponse<ProfileData>> getProfileData(String token) {
    return safeApiCall<ProfileData>(() => apiClient.getProfileData(token));
  }

  @override
  Future<BaseResponse<ProfileData>> updateProfile(
    String token,
    ProfileData newProfileData,
  ) {
    return safeApiCall<ProfileData>(
      () => apiClient.updateProfile(token, newProfileData),
    );
  }
}
