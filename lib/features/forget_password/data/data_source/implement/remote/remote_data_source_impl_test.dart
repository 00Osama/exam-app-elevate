import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/forget_password/data/data_source/interface/remote/remote_data_source.dart';
import 'package:injectable/injectable.dart';

@Named(AppStrings.test)
@Injectable(as: ForgetPasswordRemoteDataSource)
class ForgetPasswordRemoteDataSourceImpl
    implements ForgetPasswordRemoteDataSource {
  static const String _dummyEmail = 'test@gmail.com';
  static const String _dummyOTP = '1234';

  @override
  Future<BaseResponse<void>> sendEmailForResetPassword(String email) async {
    await Future.delayed(const Duration(seconds: 2));
    if (email == _dummyEmail) {
      return ErrorBaseResponse<void>.fromErrorMsg(AppStrings.emailNotFound);
    }

    return SuccessBaseResponse<void>(data: null);
  }

  @override
  Future<BaseResponse<void>> verifyOTP(String code) async {
    await Future.delayed(const Duration(seconds: 2));

    if (code == _dummyOTP) {
      return ErrorBaseResponse<void>.fromErrorMsg(AppStrings.invalidOTP);
    }

    return SuccessBaseResponse<void>(data: null);
  }

  @override
  Future<BaseResponse<void>> resetPassword(
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 2));

    if (password.length < 6) {
      return ErrorBaseResponse<void>.fromErrorMsg(
        AppStrings.passwordMustAtLeast,
      );
    }

    return SuccessBaseResponse<void>(data: null);
  }
}
