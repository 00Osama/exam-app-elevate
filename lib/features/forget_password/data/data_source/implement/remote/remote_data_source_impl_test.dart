import 'package:exam_app_elevate/Config/base_response/base_response.dart';
import 'package:exam_app_elevate/features/forget_password/data/data_source/interface/remote/remote_data_source.dart';
import 'package:injectable/injectable.dart';

@Named('test')
@LazySingleton(as: ForgetPasswordRemoteDataSource)
class ForgetPasswordRemoteDataSourceImpl
    implements ForgetPasswordRemoteDataSource {
  static const String _dummyEmail = 'test@gmail.com';
  static const String _dummyOTP = '1234';

  @override
  Future<BaseResponse<void>> sendEmailForResetPassword(String email) async {
    await Future.delayed(const Duration(seconds: 2));
    if (email == _dummyEmail) {
      return ErrorBaseResponse<void>(errorObj: Exception('Email not found'));
    }

    return SuccessBaseResponse<void>(data: null);
  }

  @override
  Future<BaseResponse<void>> verifyOTP(String code) async {
    await Future.delayed(const Duration(seconds: 2));

    if (code == _dummyOTP) {
      return ErrorBaseResponse<void>(
        errorObj: Exception('Invalid verification code'),
      );
    }

    return SuccessBaseResponse<void>(data: null);
  }

  @override
  Future<BaseResponse<void>> resetPassword(String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (password.length < 6) {
      return ErrorBaseResponse<void>(
        errorObj: Exception('Password must be at least 6 characters'),
      );
    }

    return SuccessBaseResponse<void>(data: null);
  }
}
