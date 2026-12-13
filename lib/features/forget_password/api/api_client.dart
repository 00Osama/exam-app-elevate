import 'package:dio/dio.dart';
import 'package:exam_app_elevate/Config/Constants/app_end_points.dart';
import 'package:exam_app_elevate/features/forget_password/data/models/reset_code_request.dart';
import 'package:exam_app_elevate/features/forget_password/data/models/reset_password.dart';
import 'package:exam_app_elevate/features/forget_password/data/models/send_email_for_reset_password.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'api_client.g.dart';

@RestApi()
@lazySingleton
abstract class ForgetPasswordApiClient {
  @factoryMethod
  factory ForgetPasswordApiClient(Dio dio) = _ForgetPasswordApiClient;

  // pass models to request body

  @POST(AppEndPoints.forgotPassword)
  Future<void> sendEmailForResetPassword(
    @Body() SendEmailForResetPassword accountEmail,
  );

  @POST(AppEndPoints.verifyResetCode)
  Future<void> verifyOTP(@Body() ResetCodeRequest code);

  @PUT(AppEndPoints.resetPassword)
  Future<void> resetPassword(@Body() ResetPassword newPassword);
}
