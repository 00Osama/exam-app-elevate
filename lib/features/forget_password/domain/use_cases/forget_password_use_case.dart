import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/forget_password/domain/repos/forget_password_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class ForgetPasswordUseCase {
  final ForgetPasswordRepo repository;

  ForgetPasswordUseCase(this.repository);

  Future<BaseResponse<void>> sendEmail(String email) async {
    return await repository.sendEmailForResetPassword(email);
  }
}
