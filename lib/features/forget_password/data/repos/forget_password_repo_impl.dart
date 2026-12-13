import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/forget_password/data/data_source/interface/remote/remote_data_source.dart';
import 'package:exam_app_elevate/features/forget_password/domain/repos/forget_password_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ForgetPasswordRepo)
class ForgetPasswordRepoImpl implements ForgetPasswordRepo {
  final ForgetPasswordRemoteDataSource remoteDataSource;

  ForgetPasswordRepoImpl(@Named(AppStrings.test) this.remoteDataSource);

  @override
  Future<BaseResponse<void>> sendEmailForResetPassword(String email) async {
    final response = await remoteDataSource.sendEmailForResetPassword(email);
    return response;
  }

  @override
  Future<BaseResponse<void>> verifyOTP(String code) async {
    final response = await remoteDataSource.verifyOTP(code);
    return response;
  }

  @override
  Future<BaseResponse<void>> resetPassword(
    String email,
    String password,
  ) async {
    final response = await remoteDataSource.resetPassword(email, password);
    return response;
  }
}
