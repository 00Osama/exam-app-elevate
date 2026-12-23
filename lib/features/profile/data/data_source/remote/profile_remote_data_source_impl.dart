import 'package:exam_app_elevate/Config/api_calls/safe_api_call.dart';
import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/api/api_client.dart';
import 'package:exam_app_elevate/features/profile/data/data_source/remote/profile_remote_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_new_token_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_data.dart';
import 'package:exam_app_elevate/features/profile/data/models/user.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl(this.apiClient);
  final ProfileApiClient apiClient;

  @override
  Future<BaseResponse<ProfileData>> getProfileData() {
    return safeApiCall<ProfileData>(() => apiClient.getProfileData());
  }

  @override
  Future<BaseResponse<void>> logout() {
    return safeApiCall<void>(() => apiClient.logout());
  }

  @override
  Future<BaseResponse<ChangePasswordNewTokenResponse>> changePassword(
    ChangePasswordRequestModel changePassword,
  ) {
    return safeApiCall<ChangePasswordNewTokenResponse>(
      () => apiClient.changePassword(changePassword),
    );
  }

  @override
  Future<BaseResponse<ProfileData>> updateProfile(User newProfileData) {
    return safeApiCall<ProfileData>(
      () => apiClient.updateProfile(newProfileData),
    );
  }
}
