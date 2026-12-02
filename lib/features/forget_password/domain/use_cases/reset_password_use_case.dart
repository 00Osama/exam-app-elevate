import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/forget_password/domain/repos/forget_password_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class ResetPasswordUseCase {
  final ForgetPasswordRepo repository;

  ResetPasswordUseCase(this.repository);

  Future<BaseResponse<void>> resetPassword(String password) async {
    return await repository.resetPassword(password);
  }
}
