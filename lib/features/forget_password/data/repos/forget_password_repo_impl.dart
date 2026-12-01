import 'package:exam_app_elevate/config/BaseResponse/base_response.dart';
import 'package:exam_app_elevate/features/forget_password/data/data_source/implement/remote/remote_data_source_impl_prod.dart';
import 'package:exam_app_elevate/features/forget_password/domain/repos/forget_password_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ForgetPasswordRepo)
class ForgetPasswordRepoImpl implements ForgetPasswordRepo {
  final ForgetPasswordRemoteDataSourceImpl remoteDataSource;

  ForgetPasswordRepoImpl(@Named('test') this.remoteDataSource);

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
  Future<BaseResponse<void>> resetPassword(String password) async {
    final response = await remoteDataSource.resetPassword(password);
    return response;
  }
}
