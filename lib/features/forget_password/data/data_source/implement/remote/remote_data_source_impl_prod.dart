import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/Config/api_calls.dart/safe_api_call.dart';
import 'package:exam_app_elevate/features/forget_password/api/api_client.dart';
import 'package:exam_app_elevate/features/forget_password/data/data_source/interface/remote/remote_data_source.dart';
import 'package:injectable/injectable.dart';

@Named('prod')
@LazySingleton(as: ForgetPasswordRemoteDataSource)
class ForgetPasswordRemoteDataSourceImpl
    implements ForgetPasswordRemoteDataSource {
  ForgetPasswordRemoteDataSourceImpl(this.apiClient);

  final ForgetPasswordApiClient apiClient;

  @override
  Future<BaseResponse<void>> sendEmailForResetPassword(String email) {
    return safeApiCall<void>(() => apiClient.sendEmailForResetPassword(email));
  }

  @override
  Future<BaseResponse<void>> verifyOTP(String code) {
    return safeApiCall<void>(() => apiClient.verifyOTP(code));
  }

  @override
  Future<BaseResponse<void>> resetPassword(String password) {
    return safeApiCall<void>(() => apiClient.resetPassword(password));
  }
}
