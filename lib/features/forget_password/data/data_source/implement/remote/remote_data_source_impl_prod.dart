import 'package:exam_app_elevate/Config/api_calls/safe_api_call.dart';
import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/forget_password/api/api_client.dart';
import 'package:exam_app_elevate/features/forget_password/data/data_source/interface/remote/remote_data_source.dart';
import 'package:exam_app_elevate/features/forget_password/data/models/reset_code_request.dart';
import 'package:exam_app_elevate/features/forget_password/data/models/reset_password.dart';
import 'package:exam_app_elevate/features/forget_password/data/models/send_email_for_reset_password.dart';
import 'package:injectable/injectable.dart';

@Named(AppStrings.prod)
@Injectable(as: ForgetPasswordRemoteDataSource)
class ForgetPasswordRemoteDataSourceImpl
    implements ForgetPasswordRemoteDataSource {
  ForgetPasswordRemoteDataSourceImpl(this.apiClient);

  final ForgetPasswordApiClient apiClient;

  @override
  Future<BaseResponse<void>> sendEmailForResetPassword(String email) {
    return safeApiCall<void>(
      () => apiClient.sendEmailForResetPassword(
        SendEmailForResetPassword(email: email),
      ),
    );
  }

  @override
  Future<BaseResponse<void>> verifyOTP(String code) {
    return safeApiCall<void>(
      () => apiClient.verifyOTP(ResetCodeRequest(resetCode: code)),
    );
  }

  @override
  Future<BaseResponse<void>> resetPassword(String email, String password) {
    return safeApiCall<void>(
      () => apiClient.resetPassword(
        ResetPassword(email: email, newPassword: password),
      ),
    );
  }
}
