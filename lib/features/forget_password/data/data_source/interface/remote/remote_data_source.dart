import 'package:exam_app_elevate/Config/base_response/base_response.dart';

abstract interface class ForgetPasswordRemoteDataSource {
  Future<BaseResponse<void>> sendEmailForResetPassword(String email);
  Future<BaseResponse<void>> verifyOTP(String code);
  Future<BaseResponse<void>> resetPassword(String email, String password);
}
