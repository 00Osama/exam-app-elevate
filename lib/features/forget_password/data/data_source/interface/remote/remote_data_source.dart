import 'package:exam_app_elevate/config/BaseResponse/base_response.dart';

abstract class ForgetPasswordRemoteDataSource {
  Future<BaseResponse<void>> sendEmailForResetPassword(String email);
  Future<BaseResponse<void>> verifyOTP(String code);
  Future<BaseResponse<void>> resetPassword(String password);
}
