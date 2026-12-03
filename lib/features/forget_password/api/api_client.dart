import 'package:dio/dio.dart';
import 'package:exam_app_elevate/Config/Constants/app_end_points.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'api_client.g.dart';

@RestApi()
@lazySingleton
abstract class ForgetPasswordApiClient {
  @factoryMethod
  factory ForgetPasswordApiClient(Dio dio) = _ForgetPasswordApiClient;

  @POST(AppEndPoints.forgotPassword)
  Future<void> sendEmailForResetPassword(String email);

  @POST(AppEndPoints.verifyResetCode)
  Future<void> verifyOTP(String code);

  @POST(AppEndPoints.resetPassword)
  Future<void> resetPassword(String password);
}
