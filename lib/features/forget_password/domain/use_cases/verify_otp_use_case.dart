import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/forget_password/domain/repos/forget_password_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class VerifyOtpUseCase {
  final ForgetPasswordRepo repository;

  VerifyOtpUseCase(this.repository);

  Future<BaseResponse<void>> verifyOtp(String code) async {
    return await repository.verifyOTP(code);
  }
}
